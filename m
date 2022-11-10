From: "DavidCromp" <davidcrompton1192@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Fix formatting of description
Date: Thu, 10 Nov 2022 22:39:19 +0000
Message-ID: <200597.patch.6f91351cc529@nixpkgs.nixlore.dev>
In-Reply-To: <200597@nixpkgs.nixlore.dev>
References: <200597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200597/commits/6f91351cc529692b1a6c45a91e0762ba44ba5164
X-GitHub-Login: CyborgPotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Azat Bahawi <azat+github@bahawi.net>
---
 pkgs/development/tools/tic80/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/tic80/default.nix b/pkgs/development/tools/tic80/default.nix
index 38d16715775c..883a181fd046 100644
--- a/pkgs/development/tools/tic80/default.nix
+++ b/pkgs/development/tools/tic80/default.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
-    description = "TIC-80 is a free and open source fantasy computer for making, playing and sharing tiny games.";
+    description = "TIC-80 is a free and open source fantasy computer for making, playing and sharing tiny games";
     homepage = "https://tic80.com";
     license = licenses.mit;
     platforms = platforms.all;
