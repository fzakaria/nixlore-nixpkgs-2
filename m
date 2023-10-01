From: "FavoritoHJS" <69703458+FavoritoHJS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fdk-aac: change license to fraunhofer-fdk
Date: Sun, 01 Oct 2023 17:04:01 +0000
Message-ID: <258443.patch.16a88c3fab43@nixpkgs.nixlore.dev>
In-Reply-To: <258443@nixpkgs.nixlore.dev>
References: <258443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258443/commits/16a88c3fab4393686f7d409732de6acf96953445
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This library was originally mislicensed as Apache 2.0, as that's the
license used by the project that has this library.

However the library still has the original license on it, so i'm fairly
certain that's the wrong license.

(cherry picked from commit 73fbd396790ab94e8a36158e7e82abf383703716)
---
 pkgs/development/libraries/fdk-aac/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/fdk-aac/default.nix b/pkgs/development/libraries/fdk-aac/default.nix
index 84513d20a57a..9030d02f8f1e 100644
--- a/pkgs/development/libraries/fdk-aac/default.nix
+++ b/pkgs/development/libraries/fdk-aac/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "A high-quality implementation of the AAC codec from Android";
     homepage = "https://sourceforge.net/projects/opencore-amr/";
-    license = licenses.asl20;
+    license = licenses.fraunhofer-fdk;
     maintainers = with maintainers; [ codyopel ];
     platforms = platforms.all;
   };
