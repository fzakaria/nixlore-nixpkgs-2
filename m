From: "Aidan Bennett" <aidanrichbennett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lunar-client: 2.10.1 -> 2.14.0
Date: Sun, 20 Nov 2022 18:45:36 +0000
Message-ID: <202080.patch.e0f8e779cf7a@nixpkgs.nixlore.dev>
In-Reply-To: <202080@nixpkgs.nixlore.dev>
References: <202080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202080/commits/e0f8e779cf7ae58018a50ba2c9b3caa3e802c701
X-GitHub-Login: AidanRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/lunar-client/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/lunar-client/default.nix b/pkgs/games/lunar-client/default.nix
index 8bb2e0d0a6fa..f0dd0d28e1c5 100644
--- a/pkgs/games/lunar-client/default.nix
+++ b/pkgs/games/lunar-client/default.nix
@@ -2,13 +2,13 @@
 
 let
   name = "lunar-client";
-  version = "2.10.1";
+  version = "2.14.0";
 
   desktopItem = makeDesktopItem {
     name = "lunar-client";
     exec = "lunar-client";
     icon = "lunarclient";
-    comment = "Minecraft 1.7, 1.8, 1.12, 1.15, 1.16, 1.17, and 1.18 Client";
+    comment = "Minecraft 1.7, 1.8, 1.12, 1.16, 1.17, 1.18, and 1.19 Client";
     desktopName = "Lunar Client";
     genericName = "Minecraft Client";
     categories = [ "Game" ];
@@ -21,7 +21,7 @@ let
   src = fetchurl {
     url = "https://launcherupdates.lunarclientcdn.com/Lunar%20Client-${version}.AppImage";
     name = "lunar-client.AppImage";
-    hash = "sha256-3h2FFpIIRta6hEsa/H0xo8+DUvhdQyBv9dqdd/vlwZ4=";
+    hash = "sha256-bKpNiqQQXk+dGCo2TRVkQ4gaimoFrylyIVRPODhC3Io=";
   };
 in
 appimageTools.wrapType1 rec {
@@ -36,7 +36,7 @@ appimageTools.wrapType1 rec {
   extraPkgs = pkgs: [ pkgs.libpulseaudio ];
 
   meta = with lib; {
-    description = "Minecraft 1.7, 1.8, 1.12, 1.15, 1.16, 1.17, and 1.18 Client";
+    description = "Minecraft 1.7, 1.8, 1.12, 1.16, 1.17, 1.18, and 1.19 Client";
     homepage = "https://www.lunarclient.com/";
     license = with licenses; [ unfree ];
     maintainers = with maintainers; [ zyansheep Technical27 ];
