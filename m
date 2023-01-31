From: "Neon-44" <78902360+Neon-44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] added a space for formatting
Date: Tue, 31 Jan 2023 15:55:50 +0000
Message-ID: <213799.patch.27319aa16718@nixpkgs.nixlore.dev>
In-Reply-To: <213799@nixpkgs.nixlore.dev>
References: <213799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213799/commits/27319aa167184cb66bbea9c247650a4bb12f257f
X-GitHub-Login: NoelGisler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/steam-devices/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/games/steam-devices/default.nix b/pkgs/tools/games/steam-devices/default.nix
index 132835c5cc3d..cb15700593f9 100644
--- a/pkgs/tools/games/steam-devices/default.nix
+++ b/pkgs/tools/games/steam-devices/default.nix
@@ -4,7 +4,7 @@ stdenvNoCC.mkDerivation {
     pname = "steam-devices";
     version = "2021.08.25";
 
-    src = fetchFromGitHub{
+    src = fetchFromGitHub {
         owner = "ValveSoftware";
         repo = "steam-devices";
         rev = "d87ef558408c5e7a1a793d738db4c9dc2cb5f8fa";
