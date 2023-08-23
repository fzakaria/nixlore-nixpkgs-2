From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ultrastardx: 2023.6.0 -> 2023.6.0
Date: Wed, 23 Aug 2023 11:23:18 +0000
Message-ID: <250959.patch.95b4335498c7@nixpkgs.nixlore.dev>
In-Reply-To: <250959@nixpkgs.nixlore.dev>
References: <250959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250959/commits/95b4335498c75ebb41873c272cb81eee266ee5c8
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/UltraStar-Deluxe/USDX/compare/d49e916705092f3d765d85d276b283b9e7e232a6...v2023.6.0
---
 pkgs/games/ultrastardx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/ultrastardx/default.nix b/pkgs/games/ultrastardx/default.nix
index b0991af79cbe5..dfa119fe4365f 100644
--- a/pkgs/games/ultrastardx/default.nix
+++ b/pkgs/games/ultrastardx/default.nix
@@ -31,7 +31,7 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "ultrastardx";
-  version = "2021-04-03";
+  version = "2023.6.0";
   src = fetchFromGitHub {
     owner = "UltraStar-Deluxe";
     repo = "USDX";
