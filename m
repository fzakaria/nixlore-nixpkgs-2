From: "Jonathan Niven" <3747270+jonnyniv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electrum: 4.4.4 -> 4.4.5
Date: Wed, 21 Jun 2023 09:55:41 +0000
Message-ID: <238932.patch.dc6f306ab16c@nixpkgs.nixlore.dev>
In-Reply-To: <238932@nixpkgs.nixlore.dev>
References: <238932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238932/commits/dc6f306ab16c2906fbdd544bb200fb283411e053
X-GitHub-Login: jonnyniv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some fixes, full changes in release notes:
https://github.com/spesmilo/electrum/blob/master/RELEASE-NOTES
---
 pkgs/applications/misc/electrum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index 841b7c119062..9137dc74d726 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -11,7 +11,7 @@
 }:
 
 let
-  version = "4.4.4";
+  version = "4.4.5";
 
   libsecp256k1_name =
     if stdenv.isLinux then "libsecp256k1.so.{v}"
@@ -44,7 +44,7 @@ python3.pkgs.buildPythonApplication {
 
   src = fetchurl {
     url = "https://download.electrum.org/${version}/Electrum-${version}.tar.gz";
-    sha256 = "sha256-a0In9PARV3xSJCXggKicgmBBWjiUxGF/LbP4jLZTvxc=";
+    sha256 = "sha256-rTQcnEfHaFrLvPnI1IZl9uk2D0NFLn0PSaGsI9KyLr4=";
   };
 
   postUnpack = ''
