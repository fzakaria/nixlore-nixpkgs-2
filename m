From: =?utf-8?q?Marek_Pa=C5=9Bnikowski?= <mail@marekpasnikowski.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] remove unneeded dependencies
Date: Tue, 08 Feb 2022 18:33:23 +0000
Message-ID: <158681.patch.58ad3217cf12@nixpkgs.nixlore.dev>
In-Reply-To: <158681@nixpkgs.nixlore.dev>
References: <158681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158681/commits/58ad3217cf12f8643873af106bb3ab28751ea6a1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. GTKMM
2. GLIBMM

(cherry picked from commit 3bee99b93a3bc5c51b6ba36c52d55f2e143a37be)
---
 pkgs/applications/audio/easyeffects/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/audio/easyeffects/default.nix b/pkgs/applications/audio/easyeffects/default.nix
index 379ed8d770a6..6f7ded8c2020 100644
--- a/pkgs/applications/audio/easyeffects/default.nix
+++ b/pkgs/applications/audio/easyeffects/default.nix
@@ -6,9 +6,7 @@
 , fftwFloat
 , fmt
 , glib
-, glibmm
 , gtk4
-, gtkmm4
 , itstool
 , libadwaita
 , libbs2b
@@ -60,9 +58,7 @@ stdenv.mkDerivation rec {
     fftwFloat
     fmt
     glib
-    glibmm
     gtk4
-    gtkmm4
     libadwaita
     libbs2b
     libebur128
