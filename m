From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] steamPackages.steam: use stable archive to avoid 404s
Date: Sat, 24 Apr 2021 17:32:53 +0000
Message-ID: <120554.patch.37012ffe350c@nixpkgs.nixlore.dev>
In-Reply-To: <120554@nixpkgs.nixlore.dev>
References: <120554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120554/commits/37012ffe350cb60c9e7849acf4ae316dc79ef5ba
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 69a4de62515cb3980fbb5c68120d607a3bbca5c4)
---
 pkgs/games/steam/steam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/steam/steam.nix b/pkgs/games/steam/steam.nix
index 262527bdb9c4..7e30e835f0fe 100644
--- a/pkgs/games/steam/steam.nix
+++ b/pkgs/games/steam/steam.nix
@@ -9,7 +9,7 @@ in stdenv.mkDerivation {
   inherit version;
 
   src = fetchurl {
-    url = "https://repo.steampowered.com/steam/pool/steam/s/steam/steam_${version}.tar.gz";
+    url = "https://repo.steampowered.com/steam/archive/stable/steam_${version}.tar.gz";
     sha256 = "sha256-n/iKV3jHsA77GPMk1M0MKC1fQ42tEgG8Ppgi4/9qLf8=";
   };
 
