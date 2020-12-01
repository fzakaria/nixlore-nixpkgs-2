From: "Evan Stoll" <evanjsx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/graphics/imgbrd-grabber/default.nix
Date: Tue, 01 Dec 2020 20:25:32 +0000
Message-ID: <105616.patch.e9b758a63ee2@nixpkgs.nixlore.dev>
In-Reply-To: <105616@nixpkgs.nixlore.dev>
References: <105616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105616/commits/e9b758a63ee2488c783ffcb49f01437874b4e6cc
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/graphics/imgbrd-grabber/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/imgbrd-grabber/default.nix b/pkgs/applications/graphics/imgbrd-grabber/default.nix
index abf934cebe8c..22a35b3a4cc3 100644
--- a/pkgs/applications/graphics/imgbrd-grabber/default.nix
+++ b/pkgs/applications/graphics/imgbrd-grabber/default.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation rec {
   sourceRoot = "source/src";
 
   meta = with stdenv.lib; {
-    description = "Very customizable imageboard/booru downloader with powerful filenaming features.";
+    description = "Very customizable imageboard/booru downloader with powerful filenaming features";
     license = licenses.asl20;
     homepage = "https://bionus.github.io/imgbrd-grabber/";
     maintainers = [ maintainers.evanjs ];
