-- Konfigurasi
local TARGET_PLACE_ID = 124786371598438 -- Ganti dengan ID map Delta yang benar
local SCRIPT_URL = "https://rawscripts.net/raw/Drain-the-Lake-Keyless-Open-all-chests-Auto-upgrade-autofarm-everything-241396"

-- Fungsi utama
local function initialize()
    -- Cek PlaceID saat ini
    local currentPlaceId = game.PlaceId
    
    if currentPlaceId == TARGET_PLACE_ID then
        print("[System]: PlaceID cocok. Memuat script...")
        
        -- Mencoba mengambil dan menjalankan script dari GitHub
        local success, result = pcall(function()
            return loadstring(game:HttpGet(SCRIPT_URL))()
        end)
        
        if not success then
            warn("[Error]: Gagal menjalankan script dari URL: " .. tostring(result))
        else
            print("[System]: Script berhasil dieksekusi!")
        end
    else
        warn("[System]: PlaceID tidak cocok (ID saat ini: " .. currentPlaceId .. "). Eksekusi dihentikan.")
    end
end

-- Menjalankan fungsi setelah game sepenuhnya dimuat
if game:IsLoaded() then
    initialize()
else
    game.Loaded:Connect(initialize)
end
