From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdogs-sdl: update pname
Date: Sat, 25 Feb 2023 18:59:13 +0000
Message-ID: <218305.patch.c226362e9660@nixpkgs.nixlore.dev>
In-Reply-To: <218305@nixpkgs.nixlore.dev>
References: <218305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218305/commits/c226362e96609bfa51fc47bb0d71efd694ca16ad
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows running via nix run without setting meta.mainProgram
---
 pkgs/games/cdogs-sdl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/cdogs-sdl/default.nix b/pkgs/games/cdogs-sdl/default.nix
index 9fc25296a09c..c3bd9fa1e869 100644
--- a/pkgs/games/cdogs-sdl/default.nix
+++ b/pkgs/games/cdogs-sdl/default.nix
@@ -12,11 +12,11 @@
 }:
 
 stdenv.mkDerivation rec {
-  pname = "cdogs";
+  pname = "cdogs-sdl";
   version = "1.4.1";
 
   src = fetchFromGitHub {
-    repo = "cdogs-sdl";
+    repo = pname;
     owner = "cxong";
     rev = version;
     sha256 = "sha256-CH0P8OrRUXtuqAHxDKv4ziKYdwGTccLPwpzh4xo7lQc=";
