From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: update component-packages
Date: Sat, 29 Apr 2023 20:45:15 +0000
Message-ID: <228987.patch.7bc69c5834c0@nixpkgs.nixlore.dev>
In-Reply-To: <228987@nixpkgs.nixlore.dev>
References: <228987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228987/commits/7bc69c5834c01e0dc7fb9a623db10f9ef2da669d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/component-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index bb585ac734c3..8365f5a0e128 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -1961,11 +1961,12 @@
       esphome-dashboard-api
       fnvhash
       ifaddr
+      ld2410-ble
       pyserial
       pyudev
       sqlalchemy
       zeroconf
-    ]; # missing inputs: ld2410-ble
+    ];
     "led_ble" = ps: with ps; [
       aioesphomeapi
       aiohttp-cors
@@ -4680,6 +4681,7 @@
     "launch_library"
     "laundrify"
     "lcn"
+    "ld2410_ble"
     "led_ble"
     "lg_soundbar"
     "lidarr"
