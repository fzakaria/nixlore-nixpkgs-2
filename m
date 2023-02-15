From: =?utf-8?q?Ho=C3=A0ng_Minh_Th=E1=BA=AFng?= <github@banphim.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: add speechd as python dependencies
Date: Wed, 15 Feb 2023 00:59:13 +0000
Message-ID: <216408.patch.f5f6f0582b56@nixpkgs.nixlore.dev>
In-Reply-To: <216408@nixpkgs.nixlore.dev>
References: <216408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216408/commits/f5f6f0582b56f7c0d0c6e3ba92832a5dcfb13f5b
X-GitHub-Login: myguidingstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables text to speech feature in calibre
---
 pkgs/applications/misc/calibre/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index acfe1d9284e5..d7198461eeab 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -22,6 +22,7 @@
 , qtbase
 , qtwayland
 , removeReferencesTo
+, speechd
 , sqlite
 , wrapQtAppsHook
 , xdg-utils
@@ -121,6 +122,7 @@ stdenv.mkDerivation rec {
       regex
       sip
       setuptools
+      speechd
       zeroconf
       jeepney
       pycryptodome
