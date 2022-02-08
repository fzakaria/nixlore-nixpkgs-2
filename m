From: =?utf-8?q?Marek_Pa=C5=9Bnikowski?= <mail@marekpasnikowski.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] cleanup glibmm
Date: Tue, 08 Feb 2022 18:33:27 +0000
Message-ID: <158681.patch.c459468923a2@nixpkgs.nixlore.dev>
In-Reply-To: <158681@nixpkgs.nixlore.dev>
References: <158681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158681/commits/c459468923a2ab57e5ac022729f534ff448309db
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed GLIBMM from all-packages' call to EasyEffects.

(cherry picked from commit c28893845066db65820bc5b5b05b6a3eda279ef8)
---
 pkgs/applications/audio/easyeffects/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/audio/easyeffects/default.nix b/pkgs/applications/audio/easyeffects/default.nix
index e4f559b3a502..97761d903155 100644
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
