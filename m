From: "FPS" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] blop-plugins: remove unnessecary argument
Date: Thu, 30 Dec 2021 22:37:48 +0000
Message-ID: <152820.patch.97324536200d@nixpkgs.nixlore.dev>
In-Reply-To: <152820@nixpkgs.nixlore.dev>
References: <152820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152820/commits/97324536200d339c35fcefbd7b3dec1ed9cb6780
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/blop-plugins/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/blop-plugins/default.nix b/pkgs/applications/audio/blop-plugins/default.nix
index 2051d9ac2d08..203911dcc817 100644
--- a/pkgs/applications/audio/blop-plugins/default.nix
+++ b/pkgs/applications/audio/blop-plugins/default.nix
@@ -1,11 +1,11 @@
-{ lib, stdenv, fetchurl, ladspa-sdk, pkgs, ... }:
+{ lib, stdenv, fetchurl, ladspa-sdk, ... }:
 
 stdenv.mkDerivation rec {
   pname = "blop-plugins";
   version = "0.2.8";
 
   src = fetchurl {
-    url = "http://prdownloads.sourceforge.net/blop/blop-${version}.tar.gz?download";
+    url = "http://prdownloads.sourceforge.net/blop/blop-${version}.tar.gz";
     sha256 = "sha256-focTT6xCjSw6REIxGeJz0YnvCO419Ic9fYjWRhCvPgo=";
   };
 
