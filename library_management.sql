CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;
CREATE TABLE Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE,
    nationality VARCHAR(50)
);
CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author_id INT,
    publication_year YEAR,
    genre VARCHAR(50),
    isbn VARCHAR(20) UNIQUE,
    available_copies INT DEFAULT 0,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);
CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE,
    contact_number VARCHAR(15),
    email VARCHAR(100) UNIQUE,
    membership_date DATE
);
CREATE TABLE Staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    position VARCHAR(50),
    contact_number VARCHAR(15),
    email VARCHAR(100) UNIQUE,
    hire_date DATE
);
CREATE TABLE Loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    member_id INT,
    loan_date DATE,
    return_date DATE,
    actual_return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);
INSERT INTO Authors (first_name, last_name, date_of_birth, nationality) VALUES
('J.K.', 'Rowling', '1965-07-31', 'British'),
('George', 'Orwell', '1903-06-25', 'British'),
('Agatha', 'Christie', '1890-09-15', 'British'),
('Mark', 'Twain', '1835-11-30', 'American'),
('Jane', 'Austen', '1775-12-16', 'British');
INSERT INTO Books (title, author_id, publication_year, genre, isbn, available_copies) VALUES
('Harry Potter and the Sorcerer''s Stone', 1, 1997, 'Fiction', '9780747532699', 5),
('1984', 2, 1949, 'Dystopian', '9780451524935', 3),
('Murder on the Orient Express', 3, 1934, 'Mystery', '9780062073501', 4),
('Adventures of Huckleberry Finn', 4, 1884, 'Adventure', '9780142437179', 2),
('Pride and Prejudice', 5, 1813, 'Romance', '9780141439518', 6);
ALTER TABLE Books MODIFY publication_year INT;
INSERT INTO Members (first_name, last_name, date_of_birth, contact_number, email, membership_date) VALUES
('John', 'Doe', '1985-01-15', '555-1234', 'john.doe@example.com', '2023-01-01'),
('Jane', 'Smith', '1990-07-22', '555-5678', 'jane.smith@example.com', '2023-03-15'),
('Michael', 'Johnson', '1983-02-14', '555-9876', 'michael.johnson@example.com', '2023-05-10'),
('Emily', 'Davis', '1975-12-30', '555-4321', 'emily.davis@example.com', '2023-06-20'),
('David', 'Wilson', '1988-05-20', '555-6789', 'david.wilson@example.com', '2023-08-01');
INSERT INTO Staff (first_name, last_name, position, contact_number, email, hire_date) VALUES
('Alice', 'Green', 'Librarian', '555-1111', 'alice.green@library.com', '2010-06-01'),
('Bob', 'White', 'Assistant', '555-2222', 'bob.white@library.com', '2012-07-15'),
('Charlie', 'Black', 'Librarian', '555-3333', 'charlie.black@library.com', '2014-09-10'),
('Diana', 'Red', 'Assistant', '555-4444', 'diana.red@library.com', '2011-03-21'),
('Edward', 'Blue', 'Manager', '555-5555', 'edward.blue@library.com', '2013-11-05');

SELECT book_id, title FROM Books;
SELECT member_id, first_name, last_name FROM Members;
INSERT INTO Loans (book_id, member_id, loan_date, return_date, actual_return_date) VALUES
(6, 1, '2024-08-01', '2024-08-15', NULL),
(7, 2, '2024-08-03', '2024-08-17', '2024-08-16'),
(8, 3, '2024-08-05', '2024-08-19', NULL),
(9, 4, '2024-08-07', '2024-08-21', NULL),
(10, 5, '2024-08-09', '2024-08-23', NULL);








