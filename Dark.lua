--[[
    ██████╗  █████╗ ██████╗ ██╗  ██╗██╗   ██╗███████╗
    ██╔══██╗██╔══██╗██╔══██╗██║ ██╔╝██║   ██║██╔════╝
    ██║  ██║███████║██████╔╝█████╔╝ ██║   ██║███████╗
    ██║  ██║██╔══██║██╔══██╗██╔═██╗ ██║   ██║╚════██║
    ██████╔╝██║  ██║██║  ██║██║  ██╗╚██████╔╝███████║
    ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝ ╚══════╝
                    DARKUS.LUA v2.0
        30+ İşləyən Hile | Pişik Menyu
]]

if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local Camera = Workspace.CurrentCamera

pcall(function()
    if CoreGui:FindFirstChild("DarkusMenu") then
        CoreGui.DarkusMenu:Destroy()
    end
    if CoreGui:FindFirstChild("DarkusSplash") then
        CoreGui.DarkusSplash:Destroy()
    end
end)

-- ============ AÇILIŞ EKRANI ============
local splash = Instance.new("ScreenGui")
splash.Name = "DarkusSplash"
splash.ResetOnSpawn = false
splash.Parent = CoreGui

local splashFrame = Instance.new("Frame")
splashFrame.Size = UDim2.new(1, 0, 1, 0)
splashFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 25)
splashFrame.BorderSizePixel = 0
splashFrame.Parent = splash

local catEmoji = Instance.new("TextLabel")
catEmoji.Size = UDim2.new(1, 0, 0.25, 0)
catEmoji.Position = UDim2.new(0, 0, 0.12, 0)
catEmoji.BackgroundTransparency = 1
catEmoji.Text = "🐱"
catEmoji.Font = Enum.Font.GothamBold
catEmoji.TextColor3 = Color3.fromRGB(0, 200, 255)
catEmoji.TextScaled = true
catEmoji.Parent = splashFrame

local splashText = Instance.new("TextLabel")
splashText.Size = UDim2.new(1, 0, 0.3, 0)
splashText.Position = UDim2.new(0, 0, 0.45, 0)
splashText.BackgroundTransparency = 1
splashText.Text = ""
splashText.Font = Enum.Font.GothamBold
splashText.TextColor3 = Color3.fromRGB(0, 200, 255)
splashText.TextScaled = true
splashText.Parent = splashFrame

local splashWord = "Darkus.lua"
local typed = ""
task.spawn(function()
    for i = 1, #splashWord do
        typed = typed .. splashWord:sub(i, i)
        splashText.Text = typed
        task.wait(0.12)
    end
    task.wait(0.9)
    TweenService:Create(splashFrame, TweenInfo.new(0.6), {BackgroundTransparency = 1}):Play()
    TweenService:Create(splashText, TweenInfo.new(0.6), {TextTransparency = 1}):Play()
    TweenService:Create(catEmoji, TweenInfo.new(0.6), {TextTransparency = 1}):Play()
    task.wait(0.7)
    splash:Destroy()
end)

-- ============ MENYU ============
local menu = Instance.new("ScreenGui")
menu.Name = "DarkusMenu"
menu.ResetOnSpawn = false
menu.Parent = CoreGui

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 420, 0, 520)
mainFrame.Position = UDim2.new(0.5, -210, 0.5, -260)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 35)
mainFrame.BorderSizePixel = 0
mainFrame.Visible = false
mainFrame.Parent = menu
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 30)

local ear1 = Instance.new("Frame")
ear1.Size = UDim2.new(0, 60, 0, 60)
ear1.Position = UDim2.new(0, 25, 0, -32)
ear1.BackgroundColor3 = Color3.fromRGB(20, 22, 35)
ear1.BorderSizePixel = 0
ear1.Parent = mainFrame
Instance.new("UICorner", ear1).CornerRadius = UDim.new(0, 15)

local ear2 = Instance.new("Frame")
ear2.Size = UDim2.new(0, 60, 0, 60)
ear2.Position = UDim2.new(1, -85, 0, -32)
ear2.BackgroundColor3 = Color3.fromRGB(20, 22, 35)
ear2.BorderSizePixel = 0
ear2.Parent = mainFrame
Instance.new("UICorner", ear2).CornerRadius = UDim.new(0, 15)

local eye1 = Instance.new("TextLabel")
eye1.Size = UDim2.new(0, 40, 0, 40)
eye1.Position = UDim2.new(0, 90, 0, 10)
eye1.BackgroundTransparency = 1
eye1.Text = "👁"
eye1.Font = Enum.Font.GothamBold
eye1.TextColor3 = Color3.fromRGB(0, 200, 255)
eye1.TextSize = 22
eye1.Parent = mainFrame

local eye2 = Instance.new("TextLabel")
eye2.Size = UDim2.new(0, 40, 0, 40)
eye2.Position = UDim2.new(1, -130, 0, 10)
eye2.BackgroundTransparency = 1
eye2.Text = "👁"
eye2.Font = Enum.Font.GothamBold
eye2.TextColor3 = Color3.fromRGB(0, 200, 255)
eye2.TextSize = 22
eye2.Parent = mainFrame

local nose = Instance.new("TextLabel")
nose.Size = UDim2.new(0, 30, 0, 30)
nose.Position = UDim2.new(0.5, -15, 0, 32)
nose.BackgroundTransparency = 1
nose.Text = "🐾"
nose.TextColor3 = Color3.fromRGB(0, 200, 255)
nose.Font = Enum.Font.GothamBold
nose.TextSize = 18
nose.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Position = UDim2.new(0, 0, 0, 62)
title.BackgroundTransparency = 1
title.Text = "🐱 DARKUS MENU 🐱"
title.Font = Enum.Font.GothamBold
title.TextColor3 = Color3.fromRGB(0, 200, 255)
title.TextSize = 22
title.Parent = mainFrame

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 32, 0, 32)
closeBtn.Position = UDim2.new(1, -42, 0, 10)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
closeBtn.Text = "X"
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 16
closeBtn.Parent = mainFrame
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)
closeBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
end)

local listFrame = Instance.new("ScrollingFrame")
listFrame.Size = UDim2.new(1, -30, 1, -115)
listFrame.Position = UDim2.new(0, 15, 0, 108)
listFrame.BackgroundColor3 = Color3.fromRGB(30, 33, 50)
listFrame.BorderSizePixel = 0
listFrame.ScrollBarThickness = 6
listFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
listFrame.Parent = mainFrame
Instance.new("UICorner", listFrame).CornerRadius = UDim.new(0, 15)

local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 6)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent = listFrame

local openBtn = Instance.new("TextButton")
openBtn.Size = UDim2.new(0, 70, 0, 70)
openBtn.Position = UDim2.new(0, 20, 0, 20)
openBtn.BackgroundColor3 = Color3.fromRGB(20, 22, 35)
openBtn.Text = "🐱"
openBtn.Font = Enum.Font.GothamBold
openBtn.TextSize = 32
openBtn.TextColor3 = Color3.fromRGB(0, 200, 255)
openBtn.Parent = menu
Instance.new("UICorner", openBtn).CornerRadius = UDim.new(0, 35)
openBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = not mainFrame.Visible
end)

local dragging, dragInput, dragStart, startPos
openBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = openBtn.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)
openBtn.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        openBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- ============ TOGGLE HELPER (hər toggle-un öz connection-ı) ============
local function toggle(id, name, cb)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 38)
    btn.BackgroundColor3 = Color3.fromRGB(40, 44, 65)
    btn.Text = "❌  " .. name
    btn.Font = Enum.Font.Gotham
    btn.TextColor3 = Color3.fromRGB(220, 220, 220)
    btn.TextSize = 15
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = listFrame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)

    local on = false
    local myConns = {}

    local function clearConns()
        for _, c in ipairs(myConns) do
            pcall(function() c:Disconnect() end)
        end
        myConns = {}
    end

    -- cb(on, addConn) - check `on`, əlavə etmək üçün `addConn(fn)`
    btn.MouseButton1Click:Connect(function()
        on = not on
        btn.Text = (on and "✅  " or "❌  ") .. name
        btn.BackgroundColor3 = on and Color3.fromRGB(0, 120, 180) or Color3.fromRGB(40, 44, 65)
        btn.TextColor3 = on and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(220, 220, 220)
        if not on then
            clearConns()
        end
        local ok, err = pcall(cb, on, function(c) table.insert(myConns, c) end)
        if not ok then
            warn("[Darkus] " .. name .. " xəta: " .. tostring(err))
        end
    end)
    return btn
end

local function getHum(char)
    char = char or (LocalPlayer and LocalPlayer.Character)
    if not char then return nil end
    return char:FindFirstChildOfClass("Humanoid")
end

local function getHRP(char)
    char = char or (LocalPlayer and LocalPlayer.Character)
    if not char then return nil end
    return char:FindFirstChild("HumanoidRootPart")
end

-- ============ 30 HİLE ============

-- 1. Aimbot
toggle("aimbot", "Aimbot (Mouse)", function(on, addConn)
    if not on then return end
    addConn(RunService.RenderStepped:Connect(function()
        local closest, dist = nil, 500
        local mousePos = Mouse.Hit and Mouse.Hit.Position
        if not mousePos then return end
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local head = p.Character:FindFirstChild("Head")
                if head then
                    local d = (head.Position - mousePos).Magnitude
                    if d < dist then dist = d; closest = head end
                end
            end
        end
        if closest then
            local hrp = getHRP()
            if hrp then
                hrp.CFrame = CFrame.new(hrp.Position, closest.Position)
            end
        end
    end))
end)

-- 2. Aimlock
toggle("aimlock", "Aimlock (Camera)", function(on, addConn)
    if not on then return end
    addConn(RunService.RenderStepped:Connect(function()
        -- ən yaxın oyunçunun başına bax
        local best, bestDist = nil, math.huge
        local camPos = Camera.CFrame.Position
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local head = p.Character:FindFirstChild("Head")
                if head then
                    local d = (head.Position - camPos).Magnitude
                    if d < bestDist then bestDist = d; best = head end
                end
            end
        end
        if best then
            Camera.CFrame = CFrame.new(camPos, best.Position)
        end
    end))
end)

-- 3. ESP
local espList = {}
local function removeESP(player)
    local b = espList[player]
    if b then
        pcall(function() b:Destroy() end)
        espList[player] = nil
    end
end
local function clearAllESP()
    for p, b in pairs(espList) do
        pcall(function() b:Destroy() end)
    end
    espList = {}
end

toggle("esp", "ESP (Box)", function(on, addConn)
    if not on then
        clearAllESP()
        return
    end
    addConn(RunService.RenderStepped:Connect(function()
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local root = p.Character:FindFirstChild("HumanoidRootPart")
                if root and not espList[p] then
                    local bill = Instance.new("BillboardGui")
                    bill.Name = "DARK_ESP"
                    bill.Size = UDim2.new(0, 50, 0, 50)
                    bill.AlwaysOnTop = true
                    bill.Adornee = root
                    bill.Parent = root
                    local box = Instance.new("Frame")
                    box.Size = UDim2.new(1, 0, 1, 0)
                    box.BackgroundTransparency = 1
                    box.BorderSizePixel = 2
                    box.BorderColor3 = Color3.fromRGB(0, 255, 100)
                    box.Parent = bill
                    espList[p] = bill
                end
            elseif espList[p] and (not p.Character or not p.Character:FindFirstChild("HumanoidRootPart")) then
                removeESP(p)
            end
        end
    end))
    addConn(Players.PlayerRemoving:Connect(function(plr)
        removeESP(plr)
    end))
end)

-- 4. Speed
toggle("speed", "Speed Hack (80)", function(on)
    local h = getHum()
    if h then h.WalkSpeed = on and 80 or 16 end
end)

-- 5. Jump Power
toggle("jump", "Jump Boost (100)", function(on)
    local h = getHum()
    if h then h.JumpPower = on and 100 or 50 end
end)

-- 6. Infinite Jump
toggle("infjump", "Infinite Jump", function(on, addConn)
    if not on then return end
    addConn(UserInputService.JumpRequest:Connect(function()
        local h = getHum()
        if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
    end))
end)

-- 7. Fly
local flyActive = false
toggle("fly", "Fly (WASD)", function(on, addConn)
    flyActive = on
    local hrp = getHRP()
    if not hrp then return end
    if on then
        local bv = Instance.new("BodyVelocity")
        bv.Name = "DARK_FLY"
        bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
        bv.Velocity = Vector3.new(0, 0, 0)
        bv.Parent = hrp
        task.spawn(function()
            while flyActive and bv.Parent do
                local move = Vector3.new(0, 0, 0)
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += Camera.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= Camera.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= Camera.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += Camera.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0, 1, 0) end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.new(0, 1, 0) end
                bv.Velocity = move * 80
                task.wait(0.01)
            end
            pcall(function() bv:Destroy() end)
        end)
    else
        local c = LocalPlayer.Character
        if c and c:FindFirstChild("DARK_FLY") then
            c.DARK_FLY:Destroy()
        end
    end
end)

-- 8. Noclip
toggle("noclip", "Noclip", function(on, addConn)
    if not on then
        local c = LocalPlayer.Character
        if c then
            for _, part in pairs(c:GetDescendants()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                    part.CanCollide = true
                end
            end
        end
        return
    end
    addConn(RunService.Stepped:Connect(function()
        local c = LocalPlayer.Character
        if c then
            for _, part in pairs(c:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end
    end))
end)

-- 9. Fullbright
toggle("fullbright", "Fullbright", function(on)
    if on then
        Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
        Lighting.Brightness = 2
    else
        Lighting.Ambient = Color3.fromRGB(139, 139, 139)
        Lighting.OutdoorAmbient = Color3.fromRGB(139, 139, 139)
        Lighting.Brightness = 1
    end
end)

-- 10. Kill Aura
toggle("killaura", "Kill Aura", function(on, addConn)
    if not on then return end
    addConn(RunService.Heartbeat:Connect(function()
        local myHrp = getHRP()
        if not myHrp then return end
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                if hrp and (hrp.Position - myHrp.Position).Magnitude < 15 then
                    local humanoid = p.Character:FindFirstChildOfClass("Humanoid")
                    if humanoid then humanoid:TakeDamage(10) end
                end
            end
        end
    end))
end)

-- 11. God Mode
toggle("god", "God Mode", function(on)
    local h = getHum()
    if h then
        if on then
            h.MaxHealth = math.huge
            h.Health = math.huge
        else
            h.MaxHealth = 100
            h.Health = 100
        end
    end
end)

-- 12. Anti-AFK
toggle("antiafk", "Anti-AFK", function(on, addConn)
    if not on then return end
    addConn(RunService.Heartbeat:Connect(function()
        local hrp = getHRP()
        if hrp then hrp.CFrame = hrp.CFrame end -- virtual movement
    end))
end)

-- 13. No Fog
toggle("nofog", "No Fog", function(on)
    Lighting.FogEnd = on and 1000000 or 100000
end)

-- 14. No Shadows
toggle("noshadow", "No Shadows", function(on)
    Lighting.GlobalShadows = not on
    Lighting.ShadowSoftness = on and 0 or 0.2
end)

-- 15. FOV
toggle("fov", "FOV 120", function(on)
    Camera.FieldOfView = on and 120 or 70
end)

-- 16. Hitbox Expander
toggle("hitbox", "Hitbox Expander", function(on)
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local hrp = p.Character:FindFirstChild("HumanoidRootPart")
            if hrp then hrp.Size = on and Vector3.new(20, 20, 20) or Vector3.new(4, 4, 4) end
        end
    end
end)

-- 17. Free Cam
toggle("freecam", "Free Cam", function(on)
    if on then
        Camera.CameraSubject = nil
    else
        local h = getHum()
        if h then Camera.CameraSubject = h end
    end
end)

-- 18. Teleport Random
toggle("tp_random", "Teleport Random", function(on)
    if on then
        local root = getHRP()
        if root then
            root.CFrame = root.CFrame + Vector3.new(math.random(-50, 50), 20, math.random(-50, 50))
        end
    end
end)

-- 19. No Fall Damage
toggle("nofall", "No Fall Damage", function(on)
    local h = getHum()
    if h then h.BreakJointsOnDeath = not on end
end)

-- 20. Night Vision
toggle("night", "Night Vision", function(on)
    if on then
        Lighting.FogColor = Color3.fromRGB(0, 255, 0)
        Lighting.OutdoorAmbient = Color3.fromRGB(0, 255, 0)
    else
        Lighting.FogColor = Color3.fromRGB(192, 192, 192)
        Lighting.OutdoorAmbient = Color3.fromRGB(139, 139, 139)
    end
end)

-- 21. Auto Clicker
toggle("clicker", "Auto Clicker", function(on, addConn)
    if not on then return end
    addConn(RunService.RenderStepped:Connect(function()
        if Mouse.Target then
            pcall(function()
                if Mouse.Target:IsA("ClickDetector") then
                    fireclickdetector(Mouse.Target)
                end
            end)
        end
    end))
end)

-- 22. Fast Walk 200
toggle("speed_fast", "Fast Walk (200)", function(on)
    local h = getHum()
    if h then h.WalkSpeed = on and 200 or 16 end
end)

-- 23. Slow Enemies
toggle("slow", "Slow Enemies", function(on)
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local h = p.Character:FindFirstChildOfClass("Humanoid")
            if h then h.WalkSpeed = on and 4 or 16 end
        end
    end
end)

-- 24. Invisible
toggle("invis", "Invisible", function(on)
    local c = LocalPlayer.Character
    if c then
        for _, part in pairs(c:GetDescendants()) do
            if part:IsA("BasePart") then
                part.Transparency = on and 1 or 0
                part.LocalTransparencyModifier = on and 1 or 0
            end
        end
    end
end)

-- 25. Night Mode (Dark)
toggle("nightmode", "Night Mode (Dark)", function(on)
    Lighting.Ambient = on and Color3.fromRGB(30, 30, 60) or Color3.fromRGB(139, 139, 139)
    Lighting.OutdoorAmbient = on and Color3.fromRGB(30, 30, 60) or Color3.fromRGB(
      -- 25. Night Mode (Dark)
toggle("nightmode", "Night Mode (Dark)", function(on)
    Lighting.Ambient = on and Color3.fromRGB(30, 30, 60) or Color3.fromRGB(139, 139, 139)
    Lighting.OutdoorAmbient = on and Color3.fromRGB(30, 30, 60) or Color3.fromRGB(139, 139, 139)
    Lighting.ClockTime = on and 0 or 14
end)

-- 26. Remove Fog (Full)
toggle("nofog2", "Remove Fog", function(on)
    Lighting.FogEnd = on and 1e9 or 1e5
    Lighting.FogStart = on and 1e8 or 0
end)

-- 27. Faster Animation
toggle("fastanim", "Fast Animations", function(on)
    local c = LocalPlayer.Character
    if c then
        for _, a in pairs(c:GetDescendants()) do
            if a:IsA("AnimationPlayer") then
                a:AdjustSpeed(on and 3 or 1)
            end
        end
    end
end)

-- 28. Slow Motion
toggle("slowmo", "Slow Motion", function(on)
    Workspace.Gravity = on and 50 or 196.2
end)

-- 29. Low Gravity
toggle("lowgrav", "Low Gravity", function(on)
    Workspace.Gravity = on and 50 or 196.2
end)

-- 30. Respawn
toggle("respawn", "Respawn", function(on)
    if on then
        local h = getHum()
        if h then h.Health = 0 end
    end
end)

-- scrolldırma ölçüsünü təzələ
listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    listFrame.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + 10)
end)
listFrame.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + 10)

print("[Darkus] yükləndi ✅")
