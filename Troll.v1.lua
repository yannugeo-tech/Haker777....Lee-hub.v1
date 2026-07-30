local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PrankMenuGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "ToggleButton"
ToggleButton.Size = UDim2.new(0, 100, 0, 40)
ToggleButton.Position = UDim2.new(0, 20, 0, 20)
ToggleButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.TextSize = 16
ToggleButton.Text = "Menu: OPEN"
ToggleButton.Font = Enum.Font.SourceSansBold
ToggleButton.Parent = ScreenGui

local MenuFrame = Instance.new("Frame")
MenuFrame.Name = "MenuFrame"
MenuFrame.Size = UDim2.new(0, 300, 0, 400)
MenuFrame.Position = UDim2.new(0.5, -150, 0.5, -200)
MenuFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MenuFrame.BorderSizePixel = 2
MenuFrame.Visible = false
MenuFrame.Parent = ScreenGui

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, 0, 0, 40)
TitleLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
TitleLabel.Text = "★ HACKER MENU ★"
TitleLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
TitleLabel.TextSize = 20
TitleLabel.Font = Enum.Font.SourceSansBold
TitleLabel.Parent = MenuFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Parent = MenuFrame
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 15)

TitleLabel.LayoutOrder = 1

ToggleButton.MouseButton1Click:Connect(function()
    MenuFrame.Visible = not MenuFrame.Visible
    if MenuFrame.Visible then
        ToggleButton.Text = "Menu: CLOSE"
        ToggleButton.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
    else
        ToggleButton.Text = "Menu: OPEN"
        ToggleButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    end
end)

local Button668 = Instance.new("TextButton")
Button668.Size = UDim2.new(0, 260, 0, 50)
Button668.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Button668.TextColor3 = Color3.fromRGB(255, 255, 255)
Button668.Text = "668 (Skybox & Swarm)"
Button668.TextSize = 16
Button668.Font = Enum.Font.SourceSans
Button668.LayoutOrder = 2
Button668.Parent = MenuFrame

Button668.MouseButton1Click:Connect(function()
    local userId = LocalPlayer.UserId
    local thumbType = Enum.ThumbnailType.HeadShot
    local thumbSize = Enum.ThumbnailSize.Size420x420
    local content, isReady = Players:GetUserThumbnailAsync(userId, thumbType, thumbSize)
    
    local Lighting = game:GetService("Lighting")
    for _, obj in pairs(Lighting:GetChildren()) do
        if obj:IsA("Sky") then obj:Destroy() end
    end
    
    local NewSky = Instance.new("Sky")
    NewSky.SkyboxBk = content NewSky.SkyboxDn = content NewSky.SkyboxFt = content
    NewSky.SkyboxLf = content NewSky.SkyboxRt = content NewSky.SkyboxUp = content
    NewSky.Parent = Lighting
    
    local character = LocalPlayer.Character
    if character and character:FindFirstChild("HumanoidRootPart") then
        for i = 1, 50 do
            task.spawn(function()
                local part = Instance.new("Part")
                part.Size = Vector3.new(1, 1, 1)
                part.Color = Color3.fromRGB(math.random(0,255), math.random(0,255), math.random(0,255))
                part.CanCollide = false
                part.Anchored = true
                part.Parent = workspace
                
                for tick = 1, 100 do
                    if not character:FindFirstChild("HumanoidRootPart") then break end
                    local origin = character.HumanoidRootPart.Position
                    part.Position = origin + Vector3.new(math.random(-15, 15), math.random(-5, 20), math.random(-15, 15))
                    task.wait(0.05)
                end
                part:Destroy()
            end)
        end
    end
end)

local BGMButton = Instance.new("TextButton")
BGMButton.Size = UDim2.new(0, 260, 0, 50)
BGMButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
BGMButton.TextColor3 = Color3.fromRGB(255, 255, 255)
BGMButton.Text = "PLAY BGM"
BGMButton.TextSize = 16
BGMButton.Font = Enum.Font.SourceSans
BGMButton.LayoutOrder = 3
BGMButton.Parent = MenuFrame

local Sound = Instance.new("Sound")
Sound.SoundId = "rbxassetid://183770144"
Sound.Volume = 1
Sound.Looped = true
Sound.Parent = LocalPlayer:WaitForChild("PlayerGui")

local bgmPlaying = false
BGMButton.MouseButton1Click:Connect(function()
    bgmPlaying = not bgmPlaying
    if bgmPlaying then
        Sound:Play()
        BGMButton.Text = "STOP BGM"
        BGMButton.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
    else
        Sound:Stop()
        BGMButton.Text = "PLAY BGM"
        BGMButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    end
end)

local MessageButton = Instance.new("TextButton")
MessageButton.Size = UDim2.new(0, 260, 0, 50)
MessageButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
MessageButton.TextColor3 = Color3.fromRGB(255, 255, 255)
MessageButton.Text = "MESSAGE (OFF)"
MessageButton.TextSize = 16
MessageButton.Font = Enum.Font.SourceSans
MessageButton.LayoutOrder = 4
MessageButton.Parent = MenuFrame

local TextChatService = game:GetService("TextChatService")
local spamming = false

MessageButton.MouseButton1Click:Connect(function()
    spamming = not spamming
    if spamming then
        MessageButton.Text = "MESSAGE (SPAM ON)"
        MessageButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
        
        task.spawn(function()
            while spamming do
                if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
                    local generalChannel = TextChatService.TextChannels:FindFirstChild("RBXGeneral")
                    if generalChannel then
                        generalChannel:SendAsync("Team haker777 :> join now!")
                    end
                else
                    game:GetService("ReplicatedStorage").DefaultChatSystemChatEvents.SayMessageRequest:FireServer("Team haker777 :> join now!", "All")
                end
                task.wait(0.4)
            end
        end)
    else
        MessageButton.Text = "MESSAGE (OFF)"
        MessageButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    end
end)
