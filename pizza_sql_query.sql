select * from pizza_sales;
select * from pizza_sales;
select sum(total_price) as Total_Revenue from pizza_sales;
select sum(total_price)/count(distinct order_id) as Avg_Order_Value from pizza_sales;
select sum(quantity) as Total_Pizza_Sold from pizza_sales;
select count(distinct order_id) as Total_Orders from pizza_sales;
select cast(CAST(sum(quantity) as decimal(10,2))/cast(count(distinct order_id)as decimal(10,2)) as Decimal(10,2))
from pizza_sales;

--daily trend
select datename(DW,order_date) as order_day,count(distinct order_id) as Total_Orders from pizza_sales group by
datename(DW,order_date);
--hourly trend
select datepart(hour,order_time) as Order_Hours,count(distinct order_id) as Total_Orders from pizza_sales
group by datepart(hour,order_time) order by datepart(hour,order_time);
--percentage of sales by pizza category
select pizza_category,sum(total_price) as Total_Sales,sum(total_price)*100/(select sum(total_price) 
from pizza_sales where month(order_date)=1)as PCT 
from pizza_sales where month(order_date)=1 
group by pizza_category;
--percentage of sales by pizza size
select pizza_size,cast(sum(total_price) as decimal(10,2)) as Total_Sales,cast(sum(total_price)*100/(select sum(total_price) 
from pizza_sales) as decimal(10,2)) as PCT 
from pizza_sales 
where datepart(quarter,order_date)=1
group by pizza_size
order by PCT desc;

select * from pizza_sales;
--total pizza sold by pizza category
select pizza_category,sum(quantity) as Total_Pizza_Sold from
pizza_sales group by pizza_category;

--top 5 best seller by total pizza sold
select top 5 pizza_name,sum(quantity) as Total_Pizza_Sold from pizza_sales group by pizza_name
order by sum(quantity) desc;

--bottom 5 best seller by total pizza sold
select top 5 pizza_name,sum(quantity) as Total_Pizza_Sold from pizza_sales 
where month(order_date)=8
group by pizza_name
order by sum(quantity) asc;





	