From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/36] Add quotes in URLs
Date: Sun, 24 May 2020 10:51:42 +0000
Message-ID: <88767.patch.ee22419dc3d9@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/ee22419dc3d91300b10049b2eb4910b92f804b25
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/feedbackd/default.nix        | 2 +-
 pkgs/applications/misc/phoc/default.nix             | 2 +-
 pkgs/applications/misc/squeekboard/default.nix      | 2 +-
 pkgs/applications/window-managers/phosh/default.nix | 2 +-
 pkgs/development/libraries/libcroco/default.nix     | 2 +-
 5 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
index 25d26a8056e9..d9e2cf739630 100644
--- a/pkgs/applications/misc/feedbackd/default.nix
+++ b/pkgs/applications/misc/feedbackd/default.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "A daemon to provide haptic (and later more) feedback on events";
-    homepage = https://source.puri.sm/Librem5/feedbackd;
+    homepage = "https://source.puri.sm/Librem5/feedbackd";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ masipcat ];
     platforms = platforms.linux;
diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
index c2139ce8814e..724823917b20 100644
--- a/pkgs/applications/misc/phoc/default.nix
+++ b/pkgs/applications/misc/phoc/default.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "Wayland compositor for mobile phones like the Librem 5";
-    homepage = https://source.puri.sm/Librem5/phoc;
+    homepage = "https://source.puri.sm/Librem5/phoc";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ masipcat ];
     platforms = platforms.linux;
diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
index d22695029232..b7bece5dcb09 100644
--- a/pkgs/applications/misc/squeekboard/default.nix
+++ b/pkgs/applications/misc/squeekboard/default.nix
@@ -76,7 +76,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = with stdenv.lib; {
     description = "Squeekboard is a virtual keyboard supporting Wayland";
-    homepage = https://source.puri.sm/Librem5/squeekboard;
+    homepage = "https://source.puri.sm/Librem5/squeekboard";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ masipcat ];
     platforms = platforms.linux;
diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
index 28885ab160f5..613a4f2fd0b0 100644
--- a/pkgs/applications/window-managers/phosh/default.nix
+++ b/pkgs/applications/window-managers/phosh/default.nix
@@ -139,7 +139,7 @@ in stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "A pure Wayland shell prototype for GNOME on mobile devices";
-    homepage = https://source.puri.sm/Librem5/phosh;
+    homepage = "https://source.puri.sm/Librem5/phosh";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ jtojnar ];
     platforms = platforms.linux;
diff --git a/pkgs/development/libraries/libcroco/default.nix b/pkgs/development/libraries/libcroco/default.nix
index c6f6e350c9f6..5b2e6a841476 100644
--- a/pkgs/development/libraries/libcroco/default.nix
+++ b/pkgs/development/libraries/libcroco/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "GNOME CSS2 parsing and manipulation toolkit";
-    homepage = https://gitlab.gnome.org/GNOME/libcroco;
+    homepage = "https://gitlab.gnome.org/GNOME/libcroco";
     license = licenses.lgpl2;
     platforms = platforms.unix;
   };
