loadstring([[
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")

-- Trova la palla (adatta il nome se nel gioco è diverso)
local function getBall()
    for _, obj in pairs(Workspace:GetChildren()) do
        if obj.Name:lower():find("ball") then
            return obj
        end
    end
    return nil
end

-- Offset della palla rispetto al personaggio
local OFFSET = Vector3.new(0, 2, 2)

-- Aggiorna la palla ogni frame
RunService.RenderStepped:Connect(function()
    local ball = getBall()
    if ball and hrp then
        ball.CFrame = CFrame.new(hrp.Position + OFFSET)
    end
end)

-- Blocca altri giocatori dal rubare la palla
RunService.RenderStepped:Connect(function()
    local ball = getBall()
    if ball then
        for _, touch in pairs(ball:GetTouchingParts()) do
            local hitPlayer = Players:GetPlayerFromCharacter(touch.Parent)
            if hitPlayer and hitPlayer ~= player then
                ball.CFrame = CFrame.new(hrp.Position + OFFSET)
            end
        end
    end
end)

print("TPS React Script attivo! La palla seguirà il tuo personaggio.")
]])()
