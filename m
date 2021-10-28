From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xbursttools: 2011-12-26 -> 201206
Date: Thu, 28 Oct 2021 01:32:45 +0000
Message-ID: <143265.patch.e8e021aedb4a@nixpkgs.nixlore.dev>
In-Reply-To: <143265@nixpkgs.nixlore.dev>
References: <143265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143265/commits/e8e021aedb4a84f32362c1cd7a03cb9c2a3ddb3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/xburst-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/xburst-tools/default.nix b/pkgs/tools/misc/xburst-tools/default.nix
index f3fdc7e2227f..987dec96b350 100644
--- a/pkgs/tools/misc/xburst-tools/default.nix
+++ b/pkgs/tools/misc/xburst-tools/default.nix
@@ -3,7 +3,7 @@
 }:
 
 let
-  version = "2011-12-26";
+  version = "201206";
 in
 stdenv.mkDerivation {
   pname = "xburst-tools";
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
   src = fetchgit {
     url = "git://projects.qi-hardware.com/xburst-tools.git";
     rev = "c71ce8e15db25fe49ce8702917cb17720882e341";
-    sha256 = "1hzdngs1l5ivvwnxjwzc246am6w1mj1aidcf0awh9yw0crzcjnjr";
+    sha256 = "sha256-WVrJfmaA+wS5Ao61qIKsgZuqDBHsc9kt3zsWGvSz7cM=";
   };
 
   preConfigure = ''
