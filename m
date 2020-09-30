From: "tbenst" <lensman@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencv: allow other blas/lapack
Date: Wed, 30 Sep 2020 00:07:54 +0000
Message-ID: <99130.patch.d04017d196aa@nixpkgs.nixlore.dev>
In-Reply-To: <99130@nixpkgs.nixlore.dev>
References: <99130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99130/commits/d04017d196aa7053d6ec0766b00e6b3ce0288e74
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/4.x.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index dd71b10728d8..90ef3d0380d3 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -35,8 +35,6 @@
 , AVFoundation, Cocoa, VideoDecodeAcceleration, bzip2
 }:
 
-assert blas.implementation == "openblas" && lapack.implementation == "openblas";
-
 let
   version = "4.3.0";
 
