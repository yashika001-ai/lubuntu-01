create database Lib_rary_Management_System;
use Lib_rary_Management_System;

CREATE TABLE Book (
    book_id INT PRIMARY KEY,
    book_name VARCHAR(50) NOT NULL,
    category VARCHAR(30) NOT NULL,
    price DECIMAL(8,2) CHECK (price > 0)
);

CREATE TABLE Member(
    member_id INT PRIMARY KEY,
    member_name VARCHAR(60) NOT NULL,
    age INT CHECK (age >= 5),
    book_id INT,
    phone VARCHAR(15) UNIQUE,
    FOREIGN KEY (book_id) REFERENCES Book(book_id)
);

INSERT INTO Book (book_id, book_name, category, price)
VALUES
(101, 'Database System Concepts', 'Database', 650.00),
(102, 'Computer Networks', 'Networking', 550.00),
(103, 'Operating System Concepts', 'Operating System', 700.00),
(104, 'Introduction to Algorithms', 'Algorithms', 850.00);

INSERT INTO Member (member_id, member_name, age, book_id, phone)
VALUES
(1, 'Rahul', 20, 101, '9876543210'),
(2, 'Priya', 22, 102, '9876543211'),
(3, 'Aman', 17, 103, '9876543212'),
(4, 'Neha', 25, 104, '9876543213'),
(5, 'Rohan', 19, NULL, '9876543214'),
(6, 'Simran', 15, NULL, '9876543215');

UPDATE Book
SET price = 750.00
WHERE book_id = 101;

DELETE FROM Member
WHERE member_id = 6;





