From: "Neon-44" <78902360+Neon-44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] made date adhere to ISO8601
Date: Tue, 31 Jan 2023 15:55:48 +0000
Message-ID: <213799.patch.6f5e69f794a4@nixpkgs.nixlore.dev>
In-Reply-To: <213799@nixpkgs.nixlore.dev>
References: <213799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213799/commits/6f5e69f794a42bb3b7bb43ae3ed204072a6b42ef
X-GitHub-Login: NoelGisler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/steam-devices/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/games/steam-devices/default.nix b/pkgs/tools/games/steam-devices/default.nix
index 080542626cb0..132835c5cc3d 100644
--- a/pkgs/tools/games/steam-devices/default.nix
+++ b/pkgs/tools/games/steam-devices/default.nix
@@ -2,7 +2,7 @@
 
 stdenvNoCC.mkDerivation {
     pname = "steam-devices";
-    version = "20210825";
+    version = "2021.08.25";
 
     src = fetchFromGitHub{
         owner = "ValveSoftware";
