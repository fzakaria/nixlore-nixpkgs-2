From: "Aamaruvi Yogamani" <38222826+Technical27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lunar-client: 2.8.8 -> 2.9.3
Date: Wed, 22 Dec 2021 22:35:52 +0000
Message-ID: <151848.patch.362d93f377da@nixpkgs.nixlore.dev>
In-Reply-To: <151848@nixpkgs.nixlore.dev>
References: <151848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151848/commits/362d93f377da748569ec0d813ece7d15189ee685
X-GitHub-Login: yeetpro420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/lunar-client/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/lunar-client/default.nix b/pkgs/games/lunar-client/default.nix
index 7f30383cecf9..2dc0e14daf8e 100644
--- a/pkgs/games/lunar-client/default.nix
+++ b/pkgs/games/lunar-client/default.nix
@@ -2,7 +2,7 @@
 
 let
   name = "lunar-client";
-  version = "2.8.8";
+  version = "2.9.3";
 
   desktopItem = makeDesktopItem {
     name = "Lunar Client";
@@ -21,9 +21,10 @@ let
   src = fetchurl {
     url = "https://launcherupdates.lunarclientcdn.com/Lunar%20Client-${version}.AppImage";
     name = "lunar-client.AppImage";
-    sha256 = "sha256-zPu0rc/Qi6+EyHXeXRJfkPHKK6Hr1JsENBvLt8a9WBM=";
+    sha256 = "sha256-2wlC+OAG2lvUB3yPxppNhhvNDZv4gxrNKpww9vAfStI=";
   };
-in appimageTools.wrapType1 rec {
+in
+appimageTools.wrapType1 rec {
   inherit name src;
 
   extraInstallCommands = ''
