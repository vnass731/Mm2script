--[[
    Mm2 Inventory Gaslight - Key System GUI (v2 with key input + validation)
    Edit KEY_LINK and VALID_KEY below anytime you need to change them.
]]

local KEY_LINK = "https://www.roblox.com.ss/communities/7012363670/unset"
local VALID_KEY = "MM2GASLIGHTING2026" -- the correct key someone must type to pass

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Clean up any previous instance of this GUI
if LocalPlayer.PlayerGui:FindFirstChild("MM2GaslightKeyUI") then
    LocalPlayer.PlayerGui.MM2GaslightKeyUI:Destroy()
end

-- ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MM2GaslightKeyUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 420, 0, 230)
MainFrame.Position = UDim2.new(0.5, -210, 0.5, -115)
MainFrame.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(70, 70, 80)
MainStroke.Thickness = 1.5
MainStroke.Parent = MainFrame

-- Title Bar
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 44)
TitleBar.BackgroundColor3 = Color3.fromRGB(32, 32, 38)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 12)
TitleCorner.Parent = TitleBar

local TitleMask = Instance.new("Frame")
TitleMask.Size = UDim2.new(1, 0, 0, 12)
TitleMask.Position = UDim2.new(0, 0, 1, -12)
TitleMask.BackgroundColor3 = Color3.fromRGB(32, 32, 38)
TitleMask.BorderSizePixel = 0
TitleMask.Parent = TitleBar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Name = "TitleLabel"
TitleLabel.Size = UDim2.new(1, -20, 1, 0)
TitleLabel.Position = UDim2.new(0, 16, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "Mm2 Inventory Gaslight"
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 18
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TitleBar

-- Status label
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Name = "StatusLabel"
StatusLabel.Size = UDim2.new(1, -40, 0, 24)
StatusLabel.Position = UDim2.new(0, 20, 0, 54)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "Enter your key below to continue"
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextSize = 14
StatusLabel.TextColor3 = Color3.fromRGB(180, 180, 190)
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.Parent = MainFrame

-- Key input box
local KeyBox = Instance.new("TextBox")
KeyBox.Name = "KeyBox"
KeyBox.Size = UDim2.new(1, -40, 0, 40)
KeyBox.Position = UDim2.new(0, 20, 0, 84)
KeyBox.BackgroundColor3 = Color3.fromRGB(32, 32, 38)
KeyBox.PlaceholderText = "Paste your key here..."
KeyBox.Text = ""
KeyBox.Font = Enum.Font.Gotham
KeyBox.TextSize = 14
KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.PlaceholderColor3 = Color3.fromRGB(130, 130, 140)
KeyBox.ClearTextOnFocus = false
KeyBox.Parent = MainFrame

local KeyBoxCorner = Instance.new("UICorner")
KeyBoxCorner.CornerRadius = UDim.new(0, 8)
KeyBoxCorner.Parent = KeyBox

local KeyBoxStroke = Instance.new("UIStroke")
KeyBoxStroke.Color = Color3.fromRGB(70, 70, 80)
KeyBoxStroke.Thickness = 1
KeyBoxStroke.Parent = KeyBox

-- Button container
local ButtonHolder = Instance.new("Frame")
ButtonHolder.Name = "ButtonHolder"
ButtonHolder.Size = UDim2.new(1, -40, 0, 50)
ButtonHolder.Position = UDim2.new(0, 20, 1, -70)
ButtonHolder.BackgroundTransparency = 1
ButtonHolder.Parent = MainFrame

-- Check Key button (left)
local CheckKeyButton = Instance.new("TextButton")
CheckKeyButton.Name = "CheckKeyButton"
CheckKeyButton.Size = UDim2.new(0.48, 0, 1, 0)
CheckKeyButton.Position = UDim2.new(0, 0, 0, 0)
CheckKeyButton.BackgroundColor3 = Color3.fromRGB(45, 130, 90)
CheckKeyButton.Text = "Check Key"
CheckKeyButton.Font = Enum.Font.GothamBold
CheckKeyButton.TextSize = 16
CheckKeyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CheckKeyButton.AutoButtonColor = true
CheckKeyButton.Parent = ButtonHolder

local CheckKeyCorner = Instance.new("UICorner")
CheckKeyCorner.CornerRadius = UDim.new(0, 8)
CheckKeyCorner.Parent = CheckKeyButton

-- Copy Link button (right)
local CopyLinkButton = Instance.new("TextButton")
CopyLinkButton.Name = "CopyLinkButton"
CopyLinkButton.Size = UDim2.new(0.48, 0, 1, 0)
CopyLinkButton.Position = UDim2.new(0.52, 0, 0, 0)
CopyLinkButton.BackgroundColor3 = Color3.fromRGB(55, 90, 160)
CopyLinkButton.Text = "Copy Link"
CopyLinkButton.Font = Enum.Font.GothamBold
CopyLinkButton.TextSize = 16
CopyLinkButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CopyLinkButton.AutoButtonColor = true
CopyLinkButton.Parent = ButtonHolder

local CopyLinkCorner = Instance.new("UICorner")
CopyLinkCorner.CornerRadius = UDim.new(0, 8)
CopyLinkCorner.Parent = CopyLinkButton

-- Close button
local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 28, 0, 28)
CloseButton.Position = UDim2.new(1, -36, 0, 8)
CloseButton.BackgroundColor3 = Color3.fromRGB(45, 45, 52)
CloseButton.Text = "X"
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextSize = 14
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.Parent = TitleBar

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseButton

-- Functionality

-- "Check Key": compares what the user typed in KeyBox against VALID_KEY
CheckKeyButton.MouseButton1Click:Connect(function()
    local entered = KeyBox.Text

    if entered == "" then
        StatusLabel.Text = "Please paste your key first."
        StatusLabel.TextColor3 = Color3.fromRGB(230, 160, 70)
        return
    end

    if entered == VALID_KEY then
        StatusLabel.Text = "Key accepted! Welcome."
        StatusLabel.TextColor3 = Color3.fromRGB(100, 220, 130)
        -- Put whatever should run after a successful key check below this line:
        -- e.g. load your main script, unlock features, etc.
    else
        StatusLabel.Text = "Invalid key. Get a new one with Copy Link."
        StatusLabel.TextColor3 = Color3.fromRGB(230, 90, 90)
    end
end)

-- "Copy Link": copies KEY_LINK to clipboard (executor clipboard function required)
CopyLinkButton.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(KEY_LINK)
        StatusLabel.Text = "Link copied! Get your key from it, then paste it above."
        StatusLabel.TextColor3 = Color3.fromRGB(180, 180, 190)
    else
        StatusLabel.Text = "Clipboard not supported by this executor."
        StatusLabel.TextColor3 = Color3.fromRGB(230, 90, 90)
    end
end)

CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)
