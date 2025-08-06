local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Criar GUI
local gui = Instance.new("ScreenGui", LocalPlayer:WaitForChild("PlayerGui"))
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 200, 0, 150)
frame.Position = UDim2.new(0, 100, 0, 100)
frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)

-- Campo para nome do player
local nameBox = Instance.new("TextBox", frame)
nameBox.PlaceholderText = "Nome do jogador"
nameBox.Size = UDim2.new(1, -20, 0, 30)
nameBox.Position = UDim2.new(0, 10, 0, 10)
nameBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)

-- Botão de Kick
local kickButton = Instance.new("TextButton", frame)
kickButton.Text = "Kick"
kickButton.Size = UDim2.new(1, -20, 0, 30)
kickButton.Position = UDim2.new(0, 10, 0, 50)
kickButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)

kickButton.MouseButton1Click:Connect(function()
    local name = nameBox.Text
    local target = Players:FindFirstChild(name)
    if target then
        target:Kick("Você foi kickado pelo admin.")
    end
end)

-- Botão de Jail (exemplo: prender o player em uma posição)
local jailButton = Instance.new("TextButton", frame)
jailButton.Text = "Jail"
jailButton.Size = UDim2.new(1, -20, 0, 30)
jailButton.Position = UDim2.new(0, 10, 0, 90)
jailButton.BackgroundColor3 = Color3.fromRGB(0, 0, 255)

jailButton.MouseButton1Click:Connect(function()
    local name = nameBox.Text
    local target = Players:FindFirstChild(name)
    if target and target.Character then
        target.Character:MoveTo(Vector3.new(0, 5, 0)) -- posição fictícia da "cela"
    end
end)
