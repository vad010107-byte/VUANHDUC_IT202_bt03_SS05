SELECT 
    driver_id, 
    name, 
    distance_km, 
    trust_score, 
    status
FROM 
    Drivers
WHERE 
    status = 'AVAILABLE'                -- Điều kiện 1: Đang hoạt động
    AND trust_score >= 80               -- Điều kiện 2: Điểm từ 80 trở lên
ORDER BY 
    distance_km ASC,                    -- Sắp xếp 1: Khoảng cách gần nhất
    trust_score DESC;                   -- Sắp xếp 2: Cùng khoảng cách, điểm cao hơn
