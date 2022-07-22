From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] slop: add missing libSM dependency
Date: Fri, 22 Jul 2022 20:56:34 +0000
Message-ID: <182506.patch.5b069fb4bc62@nixpkgs.nixlore.dev>
In-Reply-To: <182506@nixpkgs.nixlore.dev>
References: <182506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182506/commits/5b069fb4bc629119f2a295719b63bf525aee1ddd
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/slop/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/slop/default.nix b/pkgs/tools/misc/slop/default.nix
index 383bc30a1e81..d0736761bada 100644
--- a/pkgs/tools/misc/slop/default.nix
+++ b/pkgs/tools/misc/slop/default.nix
@@ -11,6 +11,7 @@
 , libXext
 , libXrender
 , icu
+, libSM
 }:
 
 stdenv.mkDerivation rec {
@@ -38,6 +39,7 @@ stdenv.mkDerivation rec {
     libXext
     libXrender
     icu
+    libSM
   ];
 
   meta = with lib; {
