From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/40] plasma-pa: add dependency
Date: Sat, 26 Dec 2020 21:04:36 +0000
Message-ID: <107666.patch.5f40928e450b@nixpkgs.nixlore.dev>
In-Reply-To: <107666@nixpkgs.nixlore.dev>
References: <107666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107666/commits/5f40928e450b97125ef843fc03a3d33446d97335
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/plasma-5/plasma-pa.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/plasma-5/plasma-pa.nix b/pkgs/desktops/plasma-5/plasma-pa.nix
index 00f5fefdc434..940dd8a49177 100644
--- a/pkgs/desktops/plasma-5/plasma-pa.nix
+++ b/pkgs/desktops/plasma-5/plasma-pa.nix
@@ -3,14 +3,14 @@
   extra-cmake-modules, kdoctools,
   kconfigwidgets, kcoreaddons, kdeclarative, kglobalaccel, ki18n, kwindowsystem, plasma-framework,
   qtbase, qtdeclarative,
-  gconf, glib, libcanberra-gtk3, libpulseaudio, sound-theme-freedesktop
+  gconf, glib, pcre, libcanberra-gtk3, libpulseaudio, sound-theme-freedesktop
 }:
 
 mkDerivation {
   name = "plasma-pa";
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
   buildInputs = [
-    gconf glib libcanberra-gtk3 libpulseaudio sound-theme-freedesktop
+    gconf glib pcre libcanberra-gtk3 libpulseaudio sound-theme-freedesktop
 
     kconfigwidgets kcoreaddons kdeclarative kglobalaccel ki18n plasma-framework
     kwindowsystem
