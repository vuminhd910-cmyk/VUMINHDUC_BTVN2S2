CREATE DATABASE IF NOT EXISTS custom;
USE custom; 

-- Tạo bảng gốc
CREATE TABLE customers (
    customerId INT PRIMARY KEY, 
    fullName VARCHAR(100), 
    email VARCHAR(100), 
    age INT 
);

-- Sửa lại tên bảng cho đúng là 'customers'
ALTER TABLE customers 
MODIFY email VARCHAR(100) NOT NULL; 

ALTER TABLE customers 
ADD CONSTRAINT newEmail UNIQUE (email); 

ALTER TABLE customers
ADD CONSTRAINT CHK_customerAge CHECK (age >= 0 AND age <= 120); 

-- Sửa lại tên bảng từ 'customer' thành 'customers'
ALTER TABLE customers 
MODIFY fullName VARCHAR(100) NOT NULL; 
select * from customers;  