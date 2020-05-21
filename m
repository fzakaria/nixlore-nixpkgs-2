From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fontforge: update meta.homepage
Date: Thu, 21 May 2020 22:21:29 +0000
Message-ID: <88557.patch.a16ff5ea6ed4@nixpkgs.nixlore.dev>
In-Reply-To: <88557@nixpkgs.nixlore.dev>
References: <88557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88557/commits/a16ff5ea6ed4e3bf4063279027ef44d7181c44c2
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old homepage fontforge.github.io redirects to fontforge.org
---
 pkgs/tools/misc/fontforge/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/fontforge/default.nix b/pkgs/tools/misc/fontforge/default.nix
index 43f08cd4e989..b70854c1c81a 100644
--- a/pkgs/tools/misc/fontforge/default.nix
+++ b/pkgs/tools/misc/fontforge/default.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "A font editor";
-    homepage = "https://fontforge.github.io";
+    homepage = "https://fontforge.org/";
     platforms = stdenv.lib.platforms.all;
     license = stdenv.lib.licenses.bsd3;
     maintainers = [ stdenv.lib.maintainers.erictapen ];
