create database sqlproject;

use sqlproject;

-- Customer Table

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    Age INT
);

INSERT INTO Customers (CustomerID, CustomerName, City, Age) VALUES
(1, 'Amit Sharma', 'Pune', 34),
(2, 'Neha Joshi', 'Mumbai', 27),
(3, 'Rohan Patil', 'Delhi', 42),
(4, 'Priya Singh', 'Hyderabad', 32),
(5, 'Kunal Mehta', 'Bengaluru', 29),
(6, 'Anita Rao', 'Chennai', 39),
(7, 'Vikas Jain', 'Kolkata', 51),
(8, 'Suman Gupta', 'Ahmedabad', 28),
(9, 'Rajveer Khanna', 'Pune', 44),
(10, 'Swati Deshmukh', 'Jaipur', 36);



-- Products Table

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);

INSERT INTO Products (ProductID, ProductName, Category, Price) VALUES
(101, 'HP Pavilion Laptop', 'Electronics', 58000),
(102, 'Steel Water Bottle', 'Kitchen', 450),
(103, 'Office Chair Leather', 'Furniture', 7200),
(104, 'Logitech Keyboard', 'Electronics', 1990),
(105, 'Yoga Mat Premium', 'Fitness', 1250),
(106, 'LED Monitor 24in', 'Electronics', 9100),
(107, 'Reading Lamp', 'Home Decor', 1590),
(108, 'Noise Cancelling Headphones', 'Electronics', 6500),
(109, 'Plant Pot Ceramic', 'Home Decor', 450),
(110, 'Novel: Time Traveler', 'Books', 399);

select * from products;
-- Orders Table

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    StoreCity VARCHAR(50)
);

INSERT INTO Orders (OrderID, CustomerID, OrderDate, StoreCity) VALUES
(5001, 1, '2025-01-04', 'Pune'),
(5002, 4, '2025-02-10', 'Mumbai'),
(5003, 8, '2025-02-14', 'Delhi'),
(5004, 2, '2025-03-09', 'Bengaluru'),
(5005, 9, '2025-03-22', 'Hyderabad'),
(5006, 3, '2025-04-02', 'Mumbai'),
(5007, 5, '2025-04-11', 'Chennai'),
(5008, 6, '2025-04-28', 'Pune'),
(5009, 7, '2025-05-17', 'Delhi'),
(5010, 10, '2025-05-22', 'Mumbai');


-- OrderItems

CREATE TABLE OrderItems (
    ItemID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT
);

INSERT INTO OrderItems VALUES
(1, 5001, 101, 1),
(2, 5001, 102, 2),
(3, 5002, 103, 1),
(4, 5003, 104, 3),
(5, 5004, 101, 1),
(6, 5004, 105, 2),
(7, 5005, 102, 1),
(8, 5006, 105, 1),
(9, 5008, 106, 3),
(10, 5010, 103, 1);
SELECT * FROM CUSTOMERS;

select * from orders;

select * from orderitems;

select * from products;

-- 1. Get all customer names along with their order IDs and order dates.

select C.CustomerName,o.OrderID,o.OrderDate from Customers as C
inner join
orders as O
on 
C.CustomerID= O.CustomerID;

-- 2.List ProductName, its OrderID, and Quantity purchased.

SELECT Products.ProductName, OrderItems.OrderID,OrderItems.Quantity
FROM Products
INNER JOIN 
OrderItems ON Products.ProductID = OrderItems.ProductID;


-- 3. Show CustomerName, ProductName, Quantity, and OrderDate for all orders.

SELECT C.CustomerName,P.ProductName,OI.Quantity,O.OrderDate  FROM CUSTOMERS AS C
INNER JOIN
ORDERS AS O
ON C.CUSTOMERID= O.CUSTOMERID
INNER JOIN OrderItems AS OI
ON
OI.OrderID= O.OrderID
INNER JOIN PRODUCTS AS P
ON 
P.ProductID=OI.ProductID;

-- 4. Display orders with total value (price multiplied by quantity).
--orderitems,product

SELECT O.OrderID, SUM(P.Price*OI.Quantity)  AS TOTALVALUE FROM ORDERS AS O
INNER JOIN OrderItems AS OI
ON O.OrderID= OI.OrderID
INNER JOIN PRODUCTS AS P
ON
P.ProductID= OI.ProductID
GROUP BY O.OrderID;

-- 5. Find total spending by each customer.

SELECT C.CUSTOMERNAME, SUM(P.Price*OI.Quantity) AS TOTALSPEND FROM ORDERS AS O
INNER JOIN OrderItems AS OI
ON O.OrderID= OI.OrderID
INNER JOIN PRODUCTS AS P
ON
P.ProductID= OI.ProductID
INNER JOIN CUSTOMERS AS C ON
C.CUSTOMERID = O.CUSTOMERID
GROUP BY C.CUSTOMERNAME;

-- 6. List customers who spent more than 40000.

SELECT C.CUSTOMERNAME, SUM(P.Price*OI.Quantity) AS TOTALSPEND FROM ORDERS AS O
INNER JOIN OrderItems AS OI
ON O.OrderID= OI.OrderID
INNER JOIN PRODUCTS AS P
ON
P.ProductID= OI.ProductID
INNER JOIN CUSTOMERS AS C ON
C.CUSTOMERID = O.CUSTOMERID
GROUP BY C.CUSTOMERNAME
HAVING 
    SUM(P.Price * OI.Quantity) > 40000;

-- 7. Show product-wise total revenue, but only products earning above 10000.
SELECT P.PRODUCTID,P.PRODUCTNAME,SUM(P.Price*OI.Quantity) AS TOTALREVENUE FROM PRODUCTS AS P
INNER JOIN OrderItems AS OI
ON 
P.ProductID= OI.ProductID
GROUP BY P.PRODUCTID, P.ProductName
HAVING 
    SUM(P.Price * OI.Quantity) > 10000;

-- 8. Create a view showing CustomerName, ProductName, Quantity, and Price.

CREATE VIEW VW_CUSTOMERDETAILS AS 
SELECT C.CustomerName,P.PRODUCTNAME,OI.QUANTITY,P.PRICE FROM Customers AS C
INNER JOIN Orders as O
ON
C.CustomerID= O.CustomerID
INNER JOIN
OrderItems AS OI
ON
OI.OrderID=O.OrderID
INNER JOIN
Products AS P
ON P.ProductID= OI.ProductID;

SELECT * FROM VW_CUSTOMERDETAILS;

-- 9. Create a view that shows city-wise total revenue.
CREATE VIEW CITYREVENUE AS
SELECT O.STORECITY, SUM(P.PRICE*OI.QUANTITY) AS TOTAL FROM ORDERS AS O
INNER JOIN OrderItems AS OI
ON
O.OrderID= OI.OrderID
INNER JOIN Products AS P
ON P.ProductID= OI.ProductID
GROUP BY O.StoreCity;

SELECT * FROM CITYREVENUE;


-- 10. Find customers who have ordered electronics products.
SELECT C.CustomerName FROM Customers AS C
INNER JOIN 
Orders AS O 
ON C.CustomerID = O.CustomerID
INNER JOIN
OrderItems AS OI
ON O.OrderID = OI.OrderID
INNER JOIN
Products AS P
ON P.ProductID = OI.ProductID
WHERE P.Category = 'Electronics';

-- 11.List products that have never been ordered.
SELECT * FROM PRODUCTS AS P
WHERE P.ProductID NOT IN (
SELECT PRODUCTID FROM OrderItems);


-- 12. Find top 2 revenue generating cities.
SELECT TOP 2 * FROM CITYREVENUE
ORDER BY TOTAL DESC;