From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] home-assistant: update component-packages
Date: Wed, 10 Aug 2022 19:07:55 +0000
Message-ID: <185957.patch.95fc07c200fe@nixpkgs.nixlore.dev>
In-Reply-To: <185957@nixpkgs.nixlore.dev>
References: <185957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185957/commits/95fc07c200fe8585bf94a6eb095d39dcb12734e4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/component-packages.nix     | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 5cdc68e44a45..e8d156728d47 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -1038,7 +1038,8 @@
       aiohttp-cors
       bleak
       bluetooth-adapters
-    ]; # missing inputs: govee-ble
+      govee-ble
+    ];
     "gpsd" = ps: with ps; [
       gps3
     ];
@@ -1278,7 +1279,8 @@
       aiohttp-cors
       bleak
       bluetooth-adapters
-    ]; # missing inputs: inkbird-ble
+      inkbird-ble
+    ];
     "input_boolean" = ps: with ps; [
     ];
     "input_button" = ps: with ps; [
@@ -1660,7 +1662,8 @@
       aiohttp-cors
       bleak
       bluetooth-adapters
-    ]; # missing inputs: moat-ble
+      moat-ble
+    ];
     "mobile_app" = ps: with ps; [
       pynacl
       pyturbojpeg
@@ -2394,7 +2397,8 @@
       aiohttp-cors
       bleak
       bluetooth-adapters
-    ]; # missing inputs: sensorpush-ble
+      sensorpush-ble
+    ];
     "sentry" = ps: with ps; [
       sentry-sdk
     ];
@@ -3140,7 +3144,8 @@
       aiohttp-cors
       bleak
       bluetooth-adapters
-    ]; # missing inputs: xiaomi-ble
+      xiaomi-ble
+    ];
     "xiaomi_miio" = ps: with ps; [
       construct
       micloud
@@ -3464,6 +3469,7 @@
     "google_translate"
     "google_travel_time"
     "google_wifi"
+    "govee_ble"
     "gpslogger"
     "graphite"
     "gree"
@@ -3514,6 +3520,7 @@
     "image_processing"
     "imap_email_content"
     "influxdb"
+    "inkbird"
     "input_boolean"
     "input_button"
     "input_datetime"
@@ -3591,6 +3598,7 @@
     "minecraft_server"
     "minio"
     "mjpeg"
+    "moat"
     "mobile_app"
     "modbus"
     "modem_callerid"
@@ -3729,6 +3737,7 @@
     "senseme"
     "sensibo"
     "sensor"
+    "sensorpush"
     "sentry"
     "senz"
     "seventeentrack"
@@ -3891,6 +3900,7 @@
     "xbox"
     "xiaomi"
     "xiaomi_aqara"
+    "xiaomi_ble"
     "xiaomi_miio"
     "yale_smart_alarm"
     "yamaha"
