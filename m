From: "nviets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/lightgbm/default.nix
Date: Sat, 18 Feb 2023 14:55:15 +0000
Message-ID: <216971.patch.5b4f752f9f4b@nixpkgs.nixlore.dev>
In-Reply-To: <216971@nixpkgs.nixlore.dev>
References: <216971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216971/commits/5b4f752f9f4b355677a4b94d494358ad0e283d5d
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yt <happysalada@proton.me>
---
 pkgs/development/libraries/lightgbm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/lightgbm/default.nix b/pkgs/development/libraries/lightgbm/default.nix
index bd4886285481..7ac716b326dd 100644
--- a/pkgs/development/libraries/lightgbm/default.nix
+++ b/pkgs/development/libraries/lightgbm/default.nix
@@ -108,7 +108,7 @@ stdenv.mkDerivation rec {
       cp -r java $out
       cp -r com $out
       cp -r lightgbmlib.jar $out
-    '' + lib.optionals rLibrary ''
+    '' + lib.optionalString rLibrary ''
       mkdir $out
       mkdir $out/tmp
       mkdir $out/library
