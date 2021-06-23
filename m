From: "Diffumist" <git@diffumist.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/data/themes/materia-kde/default.nix
Date: Wed, 23 Jun 2021 06:16:25 +0000
Message-ID: <127873.patch.52bc9372bfab@nixpkgs.nixlore.dev>
In-Reply-To: <127873@nixpkgs.nixlore.dev>
References: <127873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127873/commits/52bc9372bfabc2bc639ec0d21494283934f98e9b
X-GitHub-Login: Diffumist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/data/themes/materia-kde/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/data/themes/materia-kde/default.nix b/pkgs/data/themes/materia-kde/default.nix
index ebac31c6f87c..bdadebbf60d5 100644
--- a/pkgs/data/themes/materia-kde/default.nix
+++ b/pkgs/data/themes/materia-kde/default.nix
@@ -13,11 +13,6 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "PREFIX=$(out)" ];
 
-  # Make this a fixed-output derivation
-  outputHashMode = "recursive";
-  outputHashAlgo = "sha256";
-  ouputHash = "Xvr2yoIcErt5tCvwonSDN696juc9S9/F/RkAQgrIXOM=";
-
   meta = with lib; {
     description = "A port of the materia theme for Plasma";
     homepage = "https://github.com/PapirusDevelopmentTeam/materia-kde";
