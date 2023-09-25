From: "FavoritoHJS" <69703458+FavoritoHJS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fdk-aac: change license to fraunhofer-fdk
Date: Mon, 25 Sep 2023 21:19:06 +0000
Message-ID: <257338.patch.73fbd396790a@nixpkgs.nixlore.dev>
In-Reply-To: <257338@nixpkgs.nixlore.dev>
References: <257338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257338/commits/73fbd396790ab94e8a36158e7e82abf383703716
X-GitHub-Login: FavoritoHJS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This library was originally mislicensed as Apache 2.0, as that's the
license used by the project that has this library.

However the library still has the original license on it, so i'm fairly
certain that's the wrong license.
---
 pkgs/development/libraries/fdk-aac/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/fdk-aac/default.nix b/pkgs/development/libraries/fdk-aac/default.nix
index 71077d6e315e..99e211877da1 100644
--- a/pkgs/development/libraries/fdk-aac/default.nix
+++ b/pkgs/development/libraries/fdk-aac/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "A high-quality implementation of the AAC codec from Android";
     homepage = "https://sourceforge.net/projects/opencore-amr/";
-    license = licenses.asl20;
+    license = licenses.fraunhofer-fdk;
     maintainers = with maintainers; [ codyopel ];
     platforms = platforms.all;
   };
