local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "MyFarmUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(260, 180)
frame.Position = UDim2.new(0.5, -130, 0.5, -90)
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Text = "My Farm"
title.TextScaled = true
title.Parent = frame

local autoPlant = Instance.new("TextButton")
autoPlant.Size = UDim2.new(1, -20, 0, 40)
autoPlant.Position = UDim2.fromOffset(10, 50)
autoPlant.Text = "Auto Plant: OFF"
autoPlant.Parent = frame

local enabled = false

autoPlant.MouseButton1Click:Connect(function()
    enabled = not enabled
    autoPlant.Text = enabled and "Auto Plant: ON" or "Auto Plant: OFF"
end)