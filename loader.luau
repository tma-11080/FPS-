local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local StatsService = game:GetService("Stats")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "StatsDisplay"
gui.ResetOnSpawn = false

local label = Instance.new("TextLabel")
label.Parent = gui
label.Size = UDim2.new(0, 200, 0, 30)
label.Position = UDim2.new(0, 20, 0, 20)
label.BackgroundTransparency = 1
label.TextColor3 = Color3.new(1, 1, 1)
label.Font = Enum.Font.Code
label.TextSize = 16
label.TextXAlignment = Enum.TextXAlignment.Left
label.Active = true
label.Draggable = true

local fps = 0
local frameCount = 0
local lastSecond = tick()

RunService.RenderStepped:Connect(function()
    frameCount += 1
end)

local function getPing()
    local pingStat = StatsService:FindFirstChild("PerformanceStats")
    if pingStat and pingStat:FindFirstChild("Ping") then
        return math.floor(pingStat.Ping:GetValue())
    end
    return 0
end

local function getRainbowColor(t)
    local hue = (t % 5) / 5
    return Color3.fromHSV(hue, 1, 1)
end

task.spawn(function()
    while true do
        local now = tick()
        if now - lastSecond >= 1 then
            fps = frameCount
            frameCount = 0
            lastSecond = now
        end
        local ping = getPing()
        label.Text = string.format("FPS: %d  Ping: %d", fps, ping)
        label.TextColor3 = getRainbowColor(now)
        task.wait(0.1)
    end
end)
