From: =?utf-8?q?Marek_Pa=C5=9Bnikowski?= <mail@marekpasnikowski.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] cleanup glibmm
Date: Tue, 08 Feb 2022 14:26:43 +0000
Message-ID: <158626.patch.c28893845066@nixpkgs.nixlore.dev>
In-Reply-To: <158626@nixpkgs.nixlore.dev>
References: <158626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158626/commits/c28893845066db65820bc5b5b05b6a3eda279ef8
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed GLIBMM from all-packages' call to EasyEffects.
---
 pkgs/applications/audio/easyeffects/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/audio/easyeffects/default.nix b/pkgs/applications/audio/easyeffects/default.nix
index d37e52f8b8b0..38615e2dc44e 100644
--- a/pkgs/applications/audio/easyeffects/default.nix
+++ b/pkgs/applications/audio/easyeffects/default.nix
@@ -6,7 +6,6 @@
 , fftwFloat
 , fmt
 , glib
-, glibmm
 , gtk4
 , itstool
 , libadwaita
@@ -59,7 +58,6 @@ stdenv.mkDerivation rec {
     fftwFloat
     fmt
     glib
-    glibmm
     gtk4
     libadwaita
     libbs2b
