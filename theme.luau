-- kanagawa dragon script editor theme
local toolbar = plugin:CreateToolbar("Editor Themes")
local applyButton = toolbar:CreateButton(
	"Kanagawa Dragon",
	"Apply the Kanagawa Dragon color palette to the Script Editor",
	""
)
applyButton.ClickableWhenViewportHidden = true

local DRAGON = {
	bg          = Color3.fromHex("#0D0C0C"),
	bgAlt       = Color3.fromHex("#181616"),
	bgHighlight = Color3.fromHex("#282727"),
	bgSelection = Color3.fromHex("#2D4F67"),
	fg          = Color3.fromHex("#C5C9C5"),
	comment     = Color3.fromHex("#737C73"),
	lineNum     = Color3.fromHex("#625E5A"),
	keyword     = Color3.fromHex("#8992A7"),
	operator    = Color3.fromHex("#C4746E"),
	string      = Color3.fromHex("#87A987"),
	number      = Color3.fromHex("#A292A3"),
	func        = Color3.fromHex("#8BA4B0"),
	yellow      = Color3.fromHex("#C4B28A"),
	orange      = Color3.fromHex("#B6927B"),
	red         = Color3.fromHex("#C4746E"),
	errorRed    = Color3.fromHex("#E82424"),
	ruler       = Color3.fromHex("#282727"),
	whitespace  = Color3.fromHex("#393836"),
}

local THEME_MAP: { [string]: Color3 } = {
	-- editor ui
	["Background Color"]                = DRAGON.bg,
	["Text Color"]                      = DRAGON.fg,
	["Current Line Highlight Color"]    = DRAGON.bgAlt,
	["Selection Color"]                 = DRAGON.fg,
	["Selection Background Color"]      = DRAGON.bgSelection,
	["Find Selection Background Color"] = DRAGON.bgSelection,
	["Matching Word Background Color"]  = DRAGON.bgHighlight,
	["Line Number Color"]               = DRAGON.lineNum,
	["Ruler Color"]                     = DRAGON.ruler,
	["Whitespace Color"]                = DRAGON.whitespace,

	-- syntax
	["Comment Color"]                   = DRAGON.comment,
	["TODO Color"]                      = DRAGON.yellow,
	["Keyword Color"]                   = DRAGON.keyword,
	["Luau Keyword Color"]              = DRAGON.keyword,
	["Local Property Color"]            = DRAGON.fg,
	["Local Method Color"]              = DRAGON.func,
	["Built-in Function Color"]         = DRAGON.func,
	["Function Name Color"]             = DRAGON.func,
	["Self Color"]                      = DRAGON.red,
	["String Color"]                    = DRAGON.string,
	["Number Color"]                    = DRAGON.number,
	["Bool Color"]                      = DRAGON.orange,
	["Nil Color"]                       = DRAGON.orange,
	["Operator Color"]                  = DRAGON.operator,
	["Bracket Color"]                   = DRAGON.fg,

	-- diagnostics
	["Error Color"]                     = DRAGON.errorRed,
	["Warning Color"]                   = DRAGON.yellow,
}

local function applyTheme()
	local studioSettings = settings().Studio

	pcall(function()
		(studioSettings :: any)["Script Editor Color Preset"] = Enum.ScriptEditorColorPreset.Custom
	end)

	local applied, total = 0, 0
	for propName, color in THEME_MAP do
		total += 1
		local ok = pcall(function()
			(studioSettings :: any)[propName] = color
		end)
		if ok then
			applied += 1
		end
	end

	print(`[kanagawa-dragon] applied {applied}/{total} editor tokens`)
end

local connection = applyButton.Click:Connect(applyTheme)

plugin.Unloading:Connect(function()
	connection:Disconnect()
end)
