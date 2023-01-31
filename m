From: "Neon-44" <78902360+Neon-44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] doesn't need to be recursive
Date: Tue, 31 Jan 2023 15:55:47 +0000
Message-ID: <213799.patch.ad4fef5e375a@nixpkgs.nixlore.dev>
In-Reply-To: <213799@nixpkgs.nixlore.dev>
References: <213799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213799/commits/ad4fef5e375a4986a58a77e68d9097f0232f4dba
X-GitHub-Login: NoelGisler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/steam-devices/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/games/steam-devices/default.nix b/pkgs/tools/games/steam-devices/default.nix
index aa4ae3720186..080542626cb0 100644
--- a/pkgs/tools/games/steam-devices/default.nix
+++ b/pkgs/tools/games/steam-devices/default.nix
@@ -1,6 +1,6 @@
 {stdenvNoCC, fetchFromGitHub, ...}:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
     pname = "steam-devices";
     version = "20210825";
 
