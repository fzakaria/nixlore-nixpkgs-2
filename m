From: "Pablo Lamela" <palas87@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Remove trailing space
Date: Thu, 26 Jan 2023 21:39:47 +0000
Message-ID: <212843.patch.356fc5031c10@nixpkgs.nixlore.dev>
In-Reply-To: <212843@nixpkgs.nixlore.dev>
References: <212843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212843/commits/356fc5031c10ca76c0efffdb23cf5344973b2ea5
X-GitHub-Login: palas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/drivers/epson-201202w/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/misc/drivers/epson-201202w/default.nix b/pkgs/misc/drivers/epson-201202w/default.nix
index 3a3353ac5120..f721811451c0 100644
--- a/pkgs/misc/drivers/epson-201202w/default.nix
+++ b/pkgs/misc/drivers/epson-201202w/default.nix
@@ -1,11 +1,8 @@
 { lib, stdenv, fetchurl, rpmextract, autoreconfHook, file, libjpeg, cups }:
 
   stdenv.mkDerivation rec {
-  
     version = "1.0.0";
-  
     filterVersion = "1.0.0";
-
     pname = "epson-201202w";
     inherit version;
 
