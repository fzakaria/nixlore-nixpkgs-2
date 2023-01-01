From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libyafaray: remove boost from dependencies
Date: Sun, 01 Jan 2023 21:04:19 +0000
Message-ID: <208667.patch.6dfcde7ccb18@nixpkgs.nixlore.dev>
In-Reply-To: <208667@nixpkgs.nixlore.dev>
References: <208667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208667/commits/6dfcde7ccb18089e8a027ed6f94bf6c941aed085
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/libyafaray/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/graphics/libyafaray/default.nix b/pkgs/tools/graphics/libyafaray/default.nix
index 11e3dc6fafd9..db48aa678cc5 100644
--- a/pkgs/tools/graphics/libyafaray/default.nix
+++ b/pkgs/tools/graphics/libyafaray/default.nix
@@ -1,5 +1,4 @@
-{ boost165
-, cmake
+{ cmake
 , fetchFromGitHub
 , freetype
 , ilmbase
@@ -37,7 +36,6 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    boost165
     freetype
     ilmbase
     libjpeg
