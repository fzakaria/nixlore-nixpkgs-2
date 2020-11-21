From: "Max Wilson" <max@maxwilson.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: http -> https
Date: Sat, 21 Nov 2020 17:15:49 +0000
Message-ID: <104507.patch.0ee96cf36dd0@nixpkgs.nixlore.dev>
In-Reply-To: <104507@nixpkgs.nixlore.dev>
References: <104507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104507/commits/0ee96cf36dd09671142b99d221d5b046cd999a96
X-GitHub-Login: mwilsoncoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/steam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/steam/steam.nix b/pkgs/games/steam/steam.nix
index 830c97b2fb7d..20ccba641e4a 100644
--- a/pkgs/games/steam/steam.nix
+++ b/pkgs/games/steam/steam.nix
@@ -9,7 +9,7 @@ in stdenv.mkDerivation {
   inherit version;
 
   src = fetchurl {
-    url = "http://repo.steampowered.com/steam/pool/steam/s/steam/steam_${version}.tar.gz";
+    url = "https://repo.steampowered.com/steam/pool/steam/s/steam/steam_${version}.tar.gz";
     sha256 = "0c5xy57gwr14vp3wy3jpqi5dl6y7n01p2dy4jlgl9bf9x7616r6n";
   };
 
