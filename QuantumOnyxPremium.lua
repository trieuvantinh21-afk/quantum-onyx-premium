local STOCK_LOADER_URL = "https://api.luarmor.net/files/v4/loaders/0ae9fe4cf963e3a13d25eed0e2ce5940.lua"
local KEY_FILE = "Duong Kênh Kếch/Key.json"

local HttpService = game:GetService("HttpService")
local StarterGui = game:GetService("StarterGui")

local function Notify(title, desc, duration)
	pcall(function()
		StarterGui:SetCore("SendNotification", {
			Title = title or "Duong Kênh Kếch",
			Text = desc or "",
			Duration = duration or 5,
		})
	end)
end

local key = getgenv and getgenv().script_key
if (not key or tostring(key) == "") and isfile and readfile and isfile(KEY_FILE) then
	local ok, decoded = pcall(function()
		return HttpService:JSONDecode(readfile(KEY_FILE))
	end)
	if ok and type(decoded) == "table" and decoded.key and tostring(decoded.key) ~= "" then
		key = tostring(decoded.key):gsub("%s+", "")
	end
end

if key and tostring(key) ~= "" then
	key = tostring(key):gsub("%s+", "")
	getgenv().script_key = key
	if type(_G) == "table" then _G.script_key = key end
	if type(shared) == "table" then shared.script_key = key end
end

Notify("Duong Kênh Kếch", "Đang tải bản Premium...", 4)

local ok, err = pcall(function()
	loadstring(game:HttpGet(STOCK_LOADER_URL))()
end)

if not ok then
	warn("[Duong Kênh Kếch] Lỗi tải loader Premium: " .. tostring(err))
	Notify("Duong Kênh Kếch", "Lỗi khi tải loader, mở F9 để xem.", 5)
end
