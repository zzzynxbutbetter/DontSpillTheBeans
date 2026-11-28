-- Section headings on the mod's page of the new-game sandbox screen. sandbox-options.txt has no key for them, but
-- the vanilla UI draws a heading above any setting whose entry has a `title` (text: Sandbox_Title_<title>), as it
-- does on its own pages. The host settings editor and the in-game admin panel show the page without headings.

require "OptionScreens/SandboxOptions"

-- The first option of each section -> its heading.
local TITLES = {
    ["DontSpillTheBeans.Enabled"] = "DontSpillTheBeans_General",
    ["DontSpillTheBeans.FootRateSneakLiquid"] = "DontSpillTheBeans_Movement",
    ["DontSpillTheBeans.FoodSpillage"] = "DontSpillTheBeans_Food",
    ["DontSpillTheBeans.VehicleSpills"] = "DontSpillTheBeans_Vehicles",
    ["DontSpillTheBeans.RainSweatWetsBags"] = "DontSpillTheBeans_Bags",
    ["DontSpillTheBeans.HotSpillBurns"] = "DontSpillTheBeans_Hot",
    ["DontSpillTheBeans.FizzEnabled"] = "DontSpillTheBeans_Fizz",
    ["DontSpillTheBeans.SpilledScent"] = "DontSpillTheBeans_Scent",
}

local createControlForSetting = SandboxOptionsScreen.createControlForSetting
function SandboxOptionsScreen:createControlForSetting(setting, tooltip)
    if TITLES[setting.name] then setting.title = TITLES[setting.name] end
    return createControlForSetting(self, setting, tooltip)
end
