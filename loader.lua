local GAMES = {
	{ name = "Snipe For Animals", places = { 134649509355224 }, universe = 10776692342, url = "https://raw.githubusercontent.com/xmochihub/scripts/refs/heads/main/snipe-for-animals.lua" },
	{ name = "Elemental Dungeons", places = { 10515146389 }, universe = 3825332406, url = "https://raw.githubusercontent.com/xmochihub/scripts/refs/heads/main/elemental-dungeons.lua" },
	{ name = "Steal An Egg", places = { 107778070777162, 80978566387592 }, universe = 10563114921, url = "https://raw.githubusercontent.com/xmochihub/scripts/refs/heads/main/steal-an-egg.lua" },
	{ name = "Anime Pixel Legends", places = { 127888232241302 }, universe = 10774764208, url = "https://raw.githubusercontent.com/xmochihub/scripts/refs/heads/main/anime-pixel-legends.lua" },
	{ name = "Toilet Tower Defense", places = { 13775256536, 14082129854 }, universe = 4778845442, url = "https://raw.githubusercontent.com/xmochihub/scripts/refs/heads/main/toilet-tower-defense.lua" },
	{ name = "Chop a Tree and Grow an Egg", places = { 86473586185495 }, universe = 10774649708, url = "https://raw.githubusercontent.com/xmochihub/scripts/refs/heads/main/chop-a-tree-grow-an-egg.lua" },
	{ name = "Fisch", places = { 131716211654599, 16732694052 }, universe = 5750914919, url = "https://raw.githubusercontent.com/xmochihub/scripts/refs/heads/main/fisch.lua" },
	{ name = "Operation Z-Day", places = { 137591092988284, 83114359505103 }, universe = 10774046818, url = "https://raw.githubusercontent.com/xmochihub/scripts/refs/heads/main/operation-z-day.lua" },
	{ name = "Shinobi Origins", places = { 134359460940511, 90835372604018 }, universe = 10773435967, url = "https://raw.githubusercontent.com/xmochihub/scripts/refs/heads/main/shinobi-origins.lua" },
	{ name = "Blox Fruits", places = { 2753915549, 85211729168715, 4442272183, 79091703265657, 7449423635, 100117331123089, 73902483975735 }, universe = 994732206, url = "https://raw.githubusercontent.com/xmochihub/scripts/refs/heads/main/blox-fruits.lua" },
	{ name = "Eleons", places = { 135338626509366, 128481325622882 }, universe = 10066492989, url = "https://raw.githubusercontent.com/xmochihub/scripts/refs/heads/main/eleons.lua" },
	{ name = "Steal a Brainrot", places = { 109983668079237, 96342491571673, 128762245270197, 99606176102979, 99392882090073, 85621847059032, 78906538690694, 119594317142884, 128855408206367 }, universe = 7709344486, url = "https://raw.githubusercontent.com/xmochihub/scripts/refs/heads/main/steal-a-brainrot.lua" },
	{ name = "Native Southerner", places = { 129481103505596 }, universe = 10775400864, url = "https://raw.githubusercontent.com/xmochihub/scripts/refs/heads/main/native-southerner.lua" },
	{ name = "Murder Mystery 2", places = { 142823291, 335132309, 636649648, 80469437126309, 73210641948512 }, universe = 66654135, url = "https://raw.githubusercontent.com/xmochihub/scripts/refs/heads/main/murder-mystery-2.lua" },
	{ name = "Evade", places = { 9872472334, 90449594716894, 10324347967, 10662542523, 11353528705, 96537472072550, 10808838353, 10324346056 }, universe = 3647333358, url = "https://raw.githubusercontent.com/xmochihub/scripts/refs/heads/main/evade.lua" },
	{ name = "Half Punch", places = { 73547227876007 }, universe = 10773149360, url = "https://raw.githubusercontent.com/xmochihub/scripts/refs/heads/main/half-punch.lua" },
	{ name = "Anime Crusaders X", places = { 107573139811370, 72115712027203, 82961470083571 }, universe = 7660436108, url = "https://raw.githubusercontent.com/xmochihub/scripts/refs/heads/main/anime-crusaders-x.lua" },
	{ name = "Calamity", places = { 113191753203169, 92364864530407, 106602008843053 }, universe = 10771959469, url = "https://raw.githubusercontent.com/xmochihub/scripts/refs/heads/main/calamity.lua" },
}

local UNIVERSAL = "https://raw.githubusercontent.com/xmochihub/library/refs/heads/main/universal.lua"

local url = nil
for _, g in ipairs(GAMES) do
	if g.universe and g.universe == game.GameId then url = g.url end
	for _, id in ipairs(g.places or {}) do
		if id == game.PlaceId then url = g.url end
	end
end

if not url then
	local shown = pcall(function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/xmochihub/library/refs/heads/main/no-script.lua"))({ Title = "Mochi Hub", Universal = UNIVERSAL })
	end)
	if not shown then
		pcall(function()
			game:GetService("StarterGui"):SetCore("SendNotification", {
				Title = "Mochi Hub",
				Text = "This game isn't supported yet. Request it at mochihub.net/request-script",
				Duration = 10,
			})
		end)
		if UNIVERSAL then
			local ok, src = pcall(game.HttpGet, game, UNIVERSAL)
			local chunk = ok and type(src) == "string" and loadstring(src)
			if chunk then chunk() end
		end
	end
	return
end

local ok, src = pcall(game.HttpGet, game, url)
local chunk = ok and type(src) == "string" and loadstring(src)
if not chunk then
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = "Mochi Hub",
			Text = "Couldn't load the script for this game. Try again in a minute.",
			Duration = 10,
		})
	end)
	return
end
chunk()
