From: "Spongecade" <spongecade.129@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Update Minecraft wiki links to new domain
Date: Sat, 07 Oct 2023 13:15:51 +0000
Message-ID: <259579.patch.97827150aee9@nixpkgs.nixlore.dev>
In-Reply-To: <259579@nixpkgs.nixlore.dev>
References: <259579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259579/commits/97827150aee989853f46e713c48f5548d2bf1aae
X-GitHub-Login: Spongecade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/minecraft-server.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/games/minecraft-server.nix b/nixos/modules/services/games/minecraft-server.nix
index 77f92ab97db7..991a9bfbbc02 100644
--- a/nixos/modules/services/games/minecraft-server.nix
+++ b/nixos/modules/services/games/minecraft-server.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, ... }:
+\{ config, lib, pkgs, ... }:
 
 with lib;
 
@@ -34,7 +34,7 @@ let
 
   # To be able to open the firewall, we need to read out port values in the
   # server properties, but fall back to the defaults when those don't exist.
-  # These defaults are from https://minecraft.gamepedia.com/Server.properties#Java_Edition_3
+  # These defaults are from https://minecraft.wiki/w/Server.properties#Default_content
   defaultServerPort = 25565;
 
   serverPort = cfg.serverProperties.server-port or defaultServerPort;
@@ -145,7 +145,7 @@ in {
           Minecraft server properties for the server.properties file. Only has
           an effect when {option}`services.minecraft-server.declarative`
           is set to `true`. See
-          <https://minecraft.gamepedia.com/Server.properties#Java_Edition_3>
+          <https://minecraft.wiki/w/Server.properties#Java_Edition>
           for documentation on these values.
         '';
       };
@@ -161,7 +161,7 @@ in {
       jvmOpts = mkOption {
         type = types.separatedString " ";
         default = "-Xmx2048M -Xms2048M";
-        # Example options from https://minecraft.gamepedia.com/Tutorials/Server_startup_script
+        # Example options from https://minecraft.wiki/w/Tutorials/Server_startup_script
         example = "-Xms4092M -Xmx4092M -XX:+UseG1GC -XX:+CMSIncrementalPacing "
           + "-XX:+CMSClassUnloadingEnabled -XX:ParallelGCThreads=2 "
           + "-XX:MinHeapFreeRatio=5 -XX:MaxHeapFreeRatio=10";
