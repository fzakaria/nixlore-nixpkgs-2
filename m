From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wrapGAppsHook4: remove
Date: Sun, 23 Apr 2023 15:17:36 +0000
Message-ID: <227825.patch.2252a4ee9a38@nixpkgs.nixlore.dev>
In-Reply-To: <227825@nixpkgs.nixlore.dev>
References: <227825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227825/commits/2252a4ee9a386134b1cb3b41975b3928043355e5
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since wrapGAppsHook no longer adds GTK dependencies, there's now no
difference between wrapGAppsHook4 and wrapGAppsHook.
---
 doc/languages-frameworks/gnome.section.md                     | 2 +-
 pkgs/applications/accessibility/contrast/default.nix          | 4 ++--
 pkgs/applications/audio/alsa-scarlett-gui/default.nix         | 4 ++--
 pkgs/applications/audio/amberol/default.nix                   | 4 ++--
 pkgs/applications/audio/blanket/default.nix                   | 4 ++--
 pkgs/applications/audio/cavalier/default.nix                  | 4 ++--
 pkgs/applications/audio/eartag/default.nix                    | 4 ++--
 pkgs/applications/audio/easyeffects/default.nix               | 4 ++--
 pkgs/applications/audio/gtkcord4/default.nix                  | 4 ++--
 pkgs/applications/audio/mousai/default.nix                    | 4 ++--
 pkgs/applications/audio/netease-cloud-music-gtk/default.nix   | 4 ++--
 pkgs/applications/audio/shortwave/default.nix                 | 4 ++--
 pkgs/applications/audio/spot/default.nix                      | 4 ++--
 pkgs/applications/audio/tagger/default.nix                    | 4 ++--
 pkgs/applications/backup/deja-dup/default.nix                 | 4 ++--
 pkgs/applications/backup/pika-backup/default.nix              | 4 ++--
 pkgs/applications/editors/gnome-builder/default.nix           | 4 ++--
 pkgs/applications/editors/neovim/neovim-gtk.nix               | 4 ++--
 pkgs/applications/finance/denaro/default.nix                  | 4 ++--
 pkgs/applications/graphics/emblem/default.nix                 | 4 ++--
 pkgs/applications/graphics/emulsion-palette/default.nix       | 4 ++--
 pkgs/applications/graphics/eyedropper/default.nix             | 4 ++--
 pkgs/applications/graphics/gnome-decoder/default.nix          | 4 ++--
 pkgs/applications/graphics/gnome-obfuscate/default.nix        | 4 ++--
 pkgs/applications/graphics/icon-library/default.nix           | 4 ++--
 pkgs/applications/graphics/identity/default.nix               | 4 ++--
 pkgs/applications/graphics/image-roll/default.nix             | 4 ++--
 pkgs/applications/graphics/komikku/default.nix                | 4 ++--
 pkgs/applications/graphics/megapixels/default.nix             | 4 ++--
 pkgs/applications/graphics/paleta/default.nix                 | 4 ++--
 pkgs/applications/graphics/rnote/default.nix                  | 4 ++--
 pkgs/applications/graphics/symbolic-preview/default.nix       | 4 ++--
 pkgs/applications/graphics/vipsdisp/default.nix               | 4 ++--
 pkgs/applications/misc/authenticator/default.nix              | 4 ++--
 pkgs/applications/misc/bottles/default.nix                    | 4 ++--
 pkgs/applications/misc/citations/default.nix                  | 4 ++--
 pkgs/applications/misc/dialect/default.nix                    | 4 ++--
 pkgs/applications/misc/elastic/default.nix                    | 4 ++--
 pkgs/applications/misc/furtherance/default.nix                | 4 ++--
 pkgs/applications/misc/gnome-extension-manager/default.nix    | 4 ++--
 pkgs/applications/misc/gnome-firmware/default.nix             | 4 ++--
 pkgs/applications/misc/gnome-frog/default.nix                 | 4 ++--
 pkgs/applications/misc/gnome-secrets/default.nix              | 4 ++--
 pkgs/applications/misc/gradience/default.nix                  | 4 ++--
 pkgs/applications/misc/junction/default.nix                   | 4 ++--
 pkgs/applications/misc/metadata-cleaner/default.nix           | 4 ++--
 pkgs/applications/misc/notejot/default.nix                    | 4 ++--
 pkgs/applications/misc/raider/default.nix                     | 4 ++--
 pkgs/applications/misc/tuba/default.nix                       | 4 ++--
 pkgs/applications/misc/valent/default.nix                     | 4 ++--
 pkgs/applications/misc/watchmate/default.nix                  | 4 ++--
 pkgs/applications/misc/wordbook/default.nix                   | 4 ++--
 .../applications/networking/feedreaders/newsflash/default.nix | 4 ++--
 pkgs/applications/networking/giara/default.nix                | 4 ++--
 .../networking/instant-messengers/flare-signal/default.nix    | 4 ++--
 .../networking/instant-messengers/fractal-next/default.nix    | 4 ++--
 pkgs/applications/networking/p2p/fragments/default.nix        | 4 ++--
 pkgs/applications/networking/p2p/torrential/default.nix       | 4 ++--
 pkgs/applications/networking/sync/celeste/default.nix         | 4 ++--
 pkgs/applications/networking/warp/default.nix                 | 4 ++--
 pkgs/applications/office/banking/default.nix                  | 4 ++--
 pkgs/applications/office/endeavour/default.nix                | 4 ++--
 pkgs/applications/office/iotas/default.nix                    | 4 ++--
 pkgs/applications/office/karlender/default.nix                | 4 ++--
 pkgs/applications/office/khronos/default.nix                  | 4 ++--
 pkgs/applications/office/paper-note/default.nix               | 4 ++--
 pkgs/applications/science/misc/bada-bib/default.nix           | 4 ++--
 .../applications/terminal-emulators/gnome-console/default.nix | 4 ++--
 pkgs/applications/video/celluloid/default.nix                 | 4 ++--
 pkgs/applications/video/clapper/default.nix                   | 4 ++--
 pkgs/applications/video/kooha/default.nix                     | 4 ++--
 pkgs/applications/video/showmethekey/default.nix              | 4 ++--
 pkgs/applications/video/video-trimmer/default.nix             | 4 ++--
 pkgs/applications/virtualization/pods/default.nix             | 4 ++--
 pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix    | 1 -
 pkgs/desktops/gnome/apps/ghex/default.nix                     | 4 ++--
 pkgs/desktops/gnome/apps/gnome-calendar/default.nix           | 4 ++--
 pkgs/desktops/gnome/apps/gnome-characters/default.nix         | 4 ++--
 pkgs/desktops/gnome/apps/gnome-clocks/default.nix             | 4 ++--
 pkgs/desktops/gnome/apps/gnome-logs/default.nix               | 4 ++--
 pkgs/desktops/gnome/apps/gnome-maps/default.nix               | 4 ++--
 pkgs/desktops/gnome/apps/gnome-music/default.nix              | 4 ++--
 pkgs/desktops/gnome/apps/gnome-text-editor/default.nix        | 4 ++--
 pkgs/desktops/gnome/apps/gnome-weather/default.nix            | 4 ++--
 pkgs/desktops/gnome/apps/polari/default.nix                   | 4 ++--
 pkgs/desktops/gnome/core/baobab/default.nix                   | 4 ++--
 pkgs/desktops/gnome/core/epiphany/default.nix                 | 4 ++--
 pkgs/desktops/gnome/core/gnome-bluetooth/default.nix          | 4 ++--
 pkgs/desktops/gnome/core/gnome-calculator/default.nix         | 4 ++--
 pkgs/desktops/gnome/core/gnome-contacts/default.nix           | 4 ++--
 pkgs/desktops/gnome/core/gnome-font-viewer/default.nix        | 4 ++--
 pkgs/desktops/gnome/core/gnome-initial-setup/default.nix      | 4 ++--
 pkgs/desktops/gnome/core/gnome-software/default.nix           | 4 ++--
 pkgs/desktops/gnome/core/gnome-tour/default.nix               | 4 ++--
 pkgs/desktops/gnome/core/mutter/default.nix                   | 4 ++--
 pkgs/desktops/gnome/core/nautilus/default.nix                 | 4 ++--
 pkgs/desktops/gnome/core/zenity/default.nix                   | 4 ++--
 pkgs/desktops/gnome/games/gnome-chess/default.nix             | 4 ++--
 pkgs/desktops/pantheon/apps/elementary-calculator/default.nix | 4 ++--
 .../desktops/pantheon/apps/elementary-iconbrowser/default.nix | 4 ++--
 pkgs/desktops/pantheon/apps/elementary-music/default.nix      | 4 ++--
 pkgs/desktops/pantheon/apps/sideload/default.nix              | 4 ++--
 .../pantheon/desktop/elementary-onboarding/default.nix        | 4 ++--
 .../pantheon/desktop/elementary-shortcut-overlay/default.nix  | 4 ++--
 pkgs/desktops/pantheon/granite/7/default.nix                  | 4 ++--
 .../pantheon/services/xdg-desktop-portal-pantheon/default.nix | 4 ++--
 pkgs/development/libraries/gcr/4.nix                          | 4 ++--
 pkgs/development/libraries/gssdp/tools.nix                    | 4 ++--
 pkgs/development/libraries/malcontent/ui.nix                  | 4 ++--
 .../libraries/xdg-desktop-portal-gnome/default.nix            | 4 ++--
 pkgs/development/tools/ashpd-demo/default.nix                 | 4 ++--
 pkgs/development/tools/misc/d-spy/default.nix                 | 4 ++--
 pkgs/development/tools/profiling/sysprof/default.nix          | 4 ++--
 pkgs/tools/filesystems/eiciel/default.nix                     | 4 ++--
 pkgs/tools/graphics/dippi/default.nix                         | 4 ++--
 pkgs/tools/graphics/dynamic-wallpaper/default.nix             | 4 ++--
 pkgs/tools/misc/czkawka/default.nix                           | 4 ++--
 pkgs/tools/networking/iwgtk/default.nix                       | 4 ++--
 pkgs/tools/networking/whatip/default.nix                      | 4 ++--
 pkgs/tools/text/textpieces/default.nix                        | 4 ++--
 pkgs/top-level/all-packages.nix                               | 2 --
 121 files changed, 237 insertions(+), 240 deletions(-)

diff --git a/doc/languages-frameworks/gnome.section.md b/doc/languages-frameworks/gnome.section.md
index 3c8539ac4244..b9e76875b7c0 100644
--- a/doc/languages-frameworks/gnome.section.md
+++ b/doc/languages-frameworks/gnome.section.md
@@ -100,7 +100,7 @@ preFixup = ''
 
 Fortunately, there is [`wrapGAppsHook`]{#ssec-gnome-hooks-wrapgappshook}. It works in conjunction with other setup hooks that populate environment variables, and it will then wrap all executables in `bin` and `libexec` directories using said variables.
 
-For convenience, it also adds `dconf.lib` for a GIO module implementing a GSettings backend using `dconf`, `gtk3` for GSettings schemas, and `librsvg` for GdkPixbuf loader to the closure. There is also [`wrapGAppsHook4`]{#ssec-gnome-hooks-wrapgappshook4}, which replaces GTK 3 with GTK 4. And in case you are packaging a program without a graphical interface, you might want to use [`wrapGAppsNoGuiHook`]{#ssec-gnome-hooks-wrapgappsnoguihook}, which runs the same script as `wrapGAppsHook` but does not bring `gtk3` and `librsvg` into the closure.
+For convenience, it also adds `dconf.lib` for a GIO module implementing a GSettings backend using `dconf`, `gtk3` for GSettings schemas, and `librsvg` for GdkPixbuf loader to the closure. In case you are packaging a program without a graphical interface, you might want to use [`wrapGAppsNoGuiHook`]{#ssec-gnome-hooks-wrapgappsnoguihook}, which runs the same script as `wrapGAppsHook` but does not bring and `librsvg` into the closure.
 
 - `wrapGAppsHook` itself will add the package’s `share` directory to `XDG_DATA_DIRS`.
 
diff --git a/pkgs/applications/accessibility/contrast/default.nix b/pkgs/applications/accessibility/contrast/default.nix
index 9d3d568be2f6..0be611446172 100644
--- a/pkgs/applications/accessibility/contrast/default.nix
+++ b/pkgs/applications/accessibility/contrast/default.nix
@@ -12,7 +12,7 @@
 , pango
 , pkg-config
 , rustPlatform
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     rustPlatform.rust.cargo
     rustPlatform.cargoSetupHook
     rustPlatform.rust.rustc
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/audio/alsa-scarlett-gui/default.nix b/pkgs/applications/audio/alsa-scarlett-gui/default.nix
index 6433bdbe3d0f..6726bc68b148 100644
--- a/pkgs/applications/audio/alsa-scarlett-gui/default.nix
+++ b/pkgs/applications/audio/alsa-scarlett-gui/default.nix
@@ -4,7 +4,7 @@
 , pkg-config
 , alsa-lib
 , gtk4
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "DESTDIR=\${out}" "PREFIX=''" ];
   sourceRoot = "source/src";
-  nativeBuildInputs = [ pkg-config wrapGAppsHook4 ];
+  nativeBuildInputs = [ pkg-config wrapGAppsHook ];
   buildInputs = [ gtk4 alsa-lib ];
 
   meta = with lib; {
diff --git a/pkgs/applications/audio/amberol/default.nix b/pkgs/applications/audio/amberol/default.nix
index ed421277f9d0..cde9d82918b4 100644
--- a/pkgs/applications/audio/amberol/default.nix
+++ b/pkgs/applications/audio/amberol/default.nix
@@ -9,7 +9,7 @@
 , pkg-config
 , reuse
 , m4
-, wrapGAppsHook4
+, wrapGAppsHook
 , glib
 , gtk4
 , gst_all_1
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     pkg-config
     reuse
     m4
-    wrapGAppsHook4
+    wrapGAppsHook
   ] ++ (with rustPlatform; [
     cargoSetupHook
     rust.cargo
diff --git a/pkgs/applications/audio/blanket/default.nix b/pkgs/applications/audio/blanket/default.nix
index 5a3d9949f8c5..5f38d0e50dc6 100644
--- a/pkgs/applications/audio/blanket/default.nix
+++ b/pkgs/applications/audio/blanket/default.nix
@@ -3,7 +3,7 @@
 , meson
 , ninja
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , desktop-file-utils
 , appstream-glib
 , python3Packages
@@ -29,7 +29,7 @@ python3Packages.buildPythonApplication rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
     desktop-file-utils
     gobject-introspection
   ];
diff --git a/pkgs/applications/audio/cavalier/default.nix b/pkgs/applications/audio/cavalier/default.nix
index 17fdabc5bc0d..85fd658a3871 100644
--- a/pkgs/applications/audio/cavalier/default.nix
+++ b/pkgs/applications/audio/cavalier/default.nix
@@ -9,7 +9,7 @@
 , gtk4
 , librsvg
 , libadwaita
-, wrapGAppsHook4
+, wrapGAppsHook
 , appstream-glib
 , desktop-file-utils
 , cava
@@ -32,7 +32,7 @@ python3.pkgs.buildPythonApplication rec {
     ninja
     pkg-config
     gobject-introspection
-    wrapGAppsHook4
+    wrapGAppsHook
     appstream-glib
     desktop-file-utils
   ];
diff --git a/pkgs/applications/audio/eartag/default.nix b/pkgs/applications/audio/eartag/default.nix
index 29844df2c2af..8db110dd76be 100644
--- a/pkgs/applications/audio/eartag/default.nix
+++ b/pkgs/applications/audio/eartag/default.nix
@@ -4,7 +4,7 @@
 , meson
 , ninja
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , libadwaita
 , gettext
 , glib
@@ -45,7 +45,7 @@ python3Packages.buildPythonApplication rec {
     pkg-config
     gettext
     gobject-introspection
-    wrapGAppsHook4
+    wrapGAppsHook
   ] ++ lib.optional stdenv.isDarwin gtk4; # for gtk4-update-icon-cache
 
   buildInputs = [
diff --git a/pkgs/applications/audio/easyeffects/default.nix b/pkgs/applications/audio/easyeffects/default.nix
index e45627162e56..5b8a5b789345 100644
--- a/pkgs/applications/audio/easyeffects/default.nix
+++ b/pkgs/applications/audio/easyeffects/default.nix
@@ -30,7 +30,7 @@
 , speex
 , speexdsp
 , tbb
-, wrapGAppsHook4
+, wrapGAppsHook
 , zam-plugins
 , zita-convolver
 }:
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/audio/gtkcord4/default.nix b/pkgs/applications/audio/gtkcord4/default.nix
index f5b2cf5576e3..61d7883fba2b 100644
--- a/pkgs/applications/audio/gtkcord4/default.nix
+++ b/pkgs/applications/audio/gtkcord4/default.nix
@@ -14,7 +14,7 @@
 , pkg-config
 , sound-theme-freedesktop
 , withLibadwaita ? false
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 
 buildGoModule rec {
@@ -31,7 +31,7 @@ buildGoModule rec {
   nativeBuildInputs = [
     gobject-introspection
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/audio/mousai/default.nix b/pkgs/applications/audio/mousai/default.nix
index c652e3b5e4c7..96c24ed5ea4b 100644
--- a/pkgs/applications/audio/mousai/default.nix
+++ b/pkgs/applications/audio/mousai/default.nix
@@ -16,7 +16,7 @@
 , ninja
 , pkg-config
 , rustPlatform
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
   ] ++ (with rustPlatform; [
     cargoSetupHook
     rust.cargo
diff --git a/pkgs/applications/audio/netease-cloud-music-gtk/default.nix b/pkgs/applications/audio/netease-cloud-music-gtk/default.nix
index b6a04cb934bf..6525123c7537 100644
--- a/pkgs/applications/audio/netease-cloud-music-gtk/default.nix
+++ b/pkgs/applications/audio/netease-cloud-music-gtk/default.nix
@@ -10,7 +10,7 @@
 , appstream-glib
 , desktop-file-utils
 , libxml2
-, wrapGAppsHook4
+, wrapGAppsHook
 , openssl
 , dbus
 , libadwaita
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     appstream-glib # appstream-util
     desktop-file-utils # update-desktop-database
     libxml2 # xmllint
-    wrapGAppsHook4
+    wrapGAppsHook
   ] ++ (with rustPlatform; [
     cargoSetupHook
     rust.cargo
diff --git a/pkgs/applications/audio/shortwave/default.nix b/pkgs/applications/audio/shortwave/default.nix
index 807a27e67e1a..e21181997e1d 100644
--- a/pkgs/applications/audio/shortwave/default.nix
+++ b/pkgs/applications/audio/shortwave/default.nix
@@ -16,7 +16,7 @@
 , pkg-config
 , rustPlatform
 , sqlite
-, wrapGAppsHook4
+, wrapGAppsHook
 , cmake
 , libshumate
 }:
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     rustPlatform.rust.cargo
     rustPlatform.cargoSetupHook
     rustPlatform.rust.rustc
-    wrapGAppsHook4
+    wrapGAppsHook
     cmake
   ];
 
diff --git a/pkgs/applications/audio/spot/default.nix b/pkgs/applications/audio/spot/default.nix
index e6c826e77f77..e2cb7fee2aa0 100644
--- a/pkgs/applications/audio/spot/default.nix
+++ b/pkgs/applications/audio/spot/default.nix
@@ -16,7 +16,7 @@
 , openssl
 , alsa-lib
 , libpulseaudio
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     rustPlatform.rust.cargo
     rustPlatform.cargoSetupHook
     rustPlatform.rust.rustc
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/audio/tagger/default.nix b/pkgs/applications/audio/tagger/default.nix
index bac0d7c9d833..6af318e651f6 100644
--- a/pkgs/applications/audio/tagger/default.nix
+++ b/pkgs/applications/audio/tagger/default.nix
@@ -11,7 +11,7 @@
 , glib
 , gtk4
 , libadwaita
-, wrapGAppsHook4
+, wrapGAppsHook
 , desktop-file-utils
 , chromaprint # fpcalc
 }:
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
     desktop-file-utils
   ];
 
diff --git a/pkgs/applications/backup/deja-dup/default.nix b/pkgs/applications/backup/deja-dup/default.nix
index afe3cde3a596..6bc1b55bd8d4 100644
--- a/pkgs/applications/backup/deja-dup/default.nix
+++ b/pkgs/applications/backup/deja-dup/default.nix
@@ -14,7 +14,7 @@
 , libsoup_3
 , libsecret
 , libadwaita
-, wrapGAppsHook4
+, wrapGAppsHook
 , libgpg-error
 , json-glib
 , duplicity
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     gettext
     itstool
     desktop-file-utils
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/backup/pika-backup/default.nix b/pkgs/applications/backup/pika-backup/default.nix
index ef4ab30eb2c6..f275a8227230 100644
--- a/pkgs/applications/backup/pika-backup/default.nix
+++ b/pkgs/applications/backup/pika-backup/default.nix
@@ -10,7 +10,7 @@
 , ninja
 , pkg-config
 , python3
-, wrapGAppsHook4
+, wrapGAppsHook
 , borgbackup
 , gtk4
 , libadwaita
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     python3
-    wrapGAppsHook4
+    wrapGAppsHook
   ] ++ (with rustPlatform; [
     cargoSetupHook
     rust.cargo
diff --git a/pkgs/applications/editors/gnome-builder/default.nix b/pkgs/applications/editors/gnome-builder/default.nix
index 2e43f8b66eea..6d45ec026114 100644
--- a/pkgs/applications/editors/gnome-builder/default.nix
+++ b/pkgs/applications/editors/gnome-builder/default.nix
@@ -34,7 +34,7 @@
 , vala
 , vte-gtk4
 , webkitgtk_6_0
-, wrapGAppsHook4
+, wrapGAppsHook
 , dbus
 , xvfb-run
 }:
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
     pkg-config
     python3
     python3.pkgs.wrapPython
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/editors/neovim/neovim-gtk.nix b/pkgs/applications/editors/neovim/neovim-gtk.nix
index eebb980f85cb..46959938fc65 100755
--- a/pkgs/applications/editors/neovim/neovim-gtk.nix
+++ b/pkgs/applications/editors/neovim/neovim-gtk.nix
@@ -1,7 +1,7 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
-, wrapGAppsHook4
+, wrapGAppsHook
 , pkg-config
 , gdk-pixbuf
 , gtk4
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-9eZwCOP4xQtFOieqVRBAdXZrXmzdnae6PexGJ/eCyYc=";
 
-  nativeBuildInputs = [ wrapGAppsHook4 pkg-config ];
+  nativeBuildInputs = [ wrapGAppsHook pkg-config ];
 
   buildInputs = [ gdk-pixbuf gtk4 pango vte-gtk4 ];
 
diff --git a/pkgs/applications/finance/denaro/default.nix b/pkgs/applications/finance/denaro/default.nix
index 84a76e21f2b5..e5f33ae4d2f8 100644
--- a/pkgs/applications/finance/denaro/default.nix
+++ b/pkgs/applications/finance/denaro/default.nix
@@ -7,7 +7,7 @@
 , gtk4
 , libadwaita
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , glib
 , shared-mime-info
 , python3
@@ -39,7 +39,7 @@ buildDotnetModule rec {
 
   nativeBuildInputs = [
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
     glib # For glib-compile-resources
     shared-mime-info # For update-mime-database
     python3
diff --git a/pkgs/applications/graphics/emblem/default.nix b/pkgs/applications/graphics/emblem/default.nix
index 0ec8a48f3c93..01e2a39a3c6d 100644
--- a/pkgs/applications/graphics/emblem/default.nix
+++ b/pkgs/applications/graphics/emblem/default.nix
@@ -8,7 +8,7 @@
 , meson
 , ninja
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , gtk4
 , libadwaita
 , libxml2
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
   ] ++ (with rustPlatform; [
     cargoSetupHook
     rust.cargo
diff --git a/pkgs/applications/graphics/emulsion-palette/default.nix b/pkgs/applications/graphics/emulsion-palette/default.nix
index 3c2173826697..2e6350137d8e 100644
--- a/pkgs/applications/graphics/emulsion-palette/default.nix
+++ b/pkgs/applications/graphics/emulsion-palette/default.nix
@@ -4,7 +4,7 @@
 , meson
 , ninja
 , vala
-, wrapGAppsHook4
+, wrapGAppsHook
 , libadwaita
 , json-glib
 , libgee
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-xG7yZKbbNao/pzFhdTMof/lw9K12NKZi47YRaEd65ok=";
   };
 
-  nativeBuildInputs = [ meson ninja pkg-config vala wrapGAppsHook4 ];
+  nativeBuildInputs = [ meson ninja pkg-config vala wrapGAppsHook ];
 
   buildInputs = [
     desktop-file-utils
diff --git a/pkgs/applications/graphics/eyedropper/default.nix b/pkgs/applications/graphics/eyedropper/default.nix
index d088f633c3f3..f79c2f42a7a3 100644
--- a/pkgs/applications/graphics/eyedropper/default.nix
+++ b/pkgs/applications/graphics/eyedropper/default.nix
@@ -8,7 +8,7 @@
 , glib
 , gtk4
 , libadwaita
-, wrapGAppsHook4
+, wrapGAppsHook
 , appstream-glib
 , desktop-file-utils
 }:
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
     appstream-glib
     desktop-file-utils
   ] ++ (with rustPlatform; [
diff --git a/pkgs/applications/graphics/gnome-decoder/default.nix b/pkgs/applications/graphics/gnome-decoder/default.nix
index f957a8c291e8..af515b4fa696 100644
--- a/pkgs/applications/graphics/gnome-decoder/default.nix
+++ b/pkgs/applications/graphics/gnome-decoder/default.nix
@@ -16,7 +16,7 @@
 , gstreamer
 , gst-plugins-base
 , gst-plugins-bad
-, wrapGAppsHook4
+, wrapGAppsHook
 , appstream-glib
 , desktop-file-utils
 }:
@@ -43,7 +43,7 @@ clangStdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
     appstream-glib
     desktop-file-utils
   ] ++ (with rustPlatform; [
diff --git a/pkgs/applications/graphics/gnome-obfuscate/default.nix b/pkgs/applications/graphics/gnome-obfuscate/default.nix
index 4dc186c5f843..e238b9065666 100644
--- a/pkgs/applications/graphics/gnome-obfuscate/default.nix
+++ b/pkgs/applications/graphics/gnome-obfuscate/default.nix
@@ -8,7 +8,7 @@
 , pkg-config
 , python3
 , rustPlatform
-, wrapGAppsHook4
+, wrapGAppsHook
 
 , appstream-glib
 , desktop-file-utils
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     rustPlatform.cargoSetupHook
     rustPlatform.rust.cargo
     rustPlatform.rust.rustc
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/graphics/icon-library/default.nix b/pkgs/applications/graphics/icon-library/default.nix
index d62c6853976e..5c02cf91a1b4 100644
--- a/pkgs/applications/graphics/icon-library/default.nix
+++ b/pkgs/applications/graphics/icon-library/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, fetchpatch, wrapGAppsHook4
+{ lib, stdenv, fetchurl, fetchpatch, wrapGAppsHook
 , cargo, desktop-file-utils, meson, ninja, pkg-config, rustc
 , gdk-pixbuf, glib, gtk4, gtksourceview5, libadwaita, darwin
 }:
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
-    cargo desktop-file-utils meson ninja pkg-config rustc wrapGAppsHook4
+    cargo desktop-file-utils meson ninja pkg-config rustc wrapGAppsHook
   ];
   buildInputs = [
     gdk-pixbuf glib gtk4 gtksourceview5 libadwaita
diff --git a/pkgs/applications/graphics/identity/default.nix b/pkgs/applications/graphics/identity/default.nix
index ba459d5551a5..1f26a82ee3df 100644
--- a/pkgs/applications/graphics/identity/default.nix
+++ b/pkgs/applications/graphics/identity/default.nix
@@ -12,7 +12,7 @@
 , pkg-config
 , rustPlatform
 , stdenv
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
   ] ++ (with rustPlatform; [
     cargoSetupHook
     rust.cargo
diff --git a/pkgs/applications/graphics/image-roll/default.nix b/pkgs/applications/graphics/image-roll/default.nix
index 461a07837d83..720a786a283a 100644
--- a/pkgs/applications/graphics/image-roll/default.nix
+++ b/pkgs/applications/graphics/image-roll/default.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , glib
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , gtk4
 }:
 
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-cUE2IZOunR/NIo/qytORRfNqCsf87LfpKA8o/v4Nkhk=";
 
-  nativeBuildInputs = [ glib pkg-config wrapGAppsHook4 ];
+  nativeBuildInputs = [ glib pkg-config wrapGAppsHook ];
 
   buildInputs = [ gtk4 ];
 
diff --git a/pkgs/applications/graphics/komikku/default.nix b/pkgs/applications/graphics/komikku/default.nix
index 47095322fb79..bdca1f9f642d 100644
--- a/pkgs/applications/graphics/komikku/default.nix
+++ b/pkgs/applications/graphics/komikku/default.nix
@@ -13,7 +13,7 @@
 , ninja
 , pkg-config
 , python3
-, wrapGAppsHook4
+, wrapGAppsHook
 , nix-update-script
 }:
 
@@ -34,7 +34,7 @@ python3.pkgs.buildPythonApplication rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
     gettext
     glib # for glib-compile-resources
     desktop-file-utils
diff --git a/pkgs/applications/graphics/megapixels/default.nix b/pkgs/applications/graphics/megapixels/default.nix
index 14a22bfbfe17..ed9eff37aa3d 100644
--- a/pkgs/applications/graphics/megapixels/default.nix
+++ b/pkgs/applications/graphics/megapixels/default.nix
@@ -5,7 +5,7 @@
 , meson
 , ninja
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , feedbackd
 , gtk4
 , libepoxy
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/graphics/paleta/default.nix b/pkgs/applications/graphics/paleta/default.nix
index 4030cf4439a1..e856c82926b1 100644
--- a/pkgs/applications/graphics/paleta/default.nix
+++ b/pkgs/applications/graphics/paleta/default.nix
@@ -5,7 +5,7 @@
 , meson
 , ninja
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , appstream-glib
 , desktop-file-utils
 , glib
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
     appstream-glib
     desktop-file-utils
   ] ++ (with rustPlatform; [
diff --git a/pkgs/applications/graphics/rnote/default.nix b/pkgs/applications/graphics/rnote/default.nix
index 1e4a5b783370..7052c878fbf9 100644
--- a/pkgs/applications/graphics/rnote/default.nix
+++ b/pkgs/applications/graphics/rnote/default.nix
@@ -18,7 +18,7 @@
 , python3
 , rustPlatform
 , shared-mime-info
-, wrapGAppsHook4
+, wrapGAppsHook
 , AudioUnit
 }:
 
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     rustPlatform.rust.cargo
     rustPlatform.rust.rustc
     shared-mime-info # For update-mime-database
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   dontUseCmakeConfigure = true;
diff --git a/pkgs/applications/graphics/symbolic-preview/default.nix b/pkgs/applications/graphics/symbolic-preview/default.nix
index b73d481966b1..ed5b47b06b46 100644
--- a/pkgs/applications/graphics/symbolic-preview/default.nix
+++ b/pkgs/applications/graphics/symbolic-preview/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, wrapGAppsHook4
+{ lib, stdenv, fetchurl, wrapGAppsHook
 , cargo, desktop-file-utils, meson, ninja, pkg-config, rustc
 , glib, gtk4, libadwaita, libxml2
 }:
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    cargo desktop-file-utils meson ninja pkg-config rustc wrapGAppsHook4
+    cargo desktop-file-utils meson ninja pkg-config rustc wrapGAppsHook
   ];
   buildInputs = [ glib gtk4 libadwaita libxml2 ];
 
diff --git a/pkgs/applications/graphics/vipsdisp/default.nix b/pkgs/applications/graphics/vipsdisp/default.nix
index 01601657c8f3..97672eac0a61 100644
--- a/pkgs/applications/graphics/vipsdisp/default.nix
+++ b/pkgs/applications/graphics/vipsdisp/default.nix
@@ -4,7 +4,7 @@
 , meson
 , ninja
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , vips
 , gtk4
 , python3
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/misc/authenticator/default.nix b/pkgs/applications/misc/authenticator/default.nix
index 226219ca2483..ea7eb2a64194 100644
--- a/pkgs/applications/misc/authenticator/default.nix
+++ b/pkgs/applications/misc/authenticator/default.nix
@@ -7,7 +7,7 @@
 , ninja
 , pkg-config
 , rustPlatform
-, wrapGAppsHook4
+, wrapGAppsHook
 , gdk-pixbuf
 , glib
 , gst_all_1
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
   ] ++ (with rustPlatform; [
     cargoSetupHook
     rust.cargo
diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
index 1c7a382cb385..380fd92ac69f 100644
--- a/pkgs/applications/misc/bottles/default.nix
+++ b/pkgs/applications/misc/bottles/default.nix
@@ -7,7 +7,7 @@
 , meson
 , ninja
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , appstream-glib
 , desktop-file-utils
 , librsvg
@@ -54,7 +54,7 @@ python3Packages.buildPythonApplication rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
     gtk4 # gtk4-update-icon-cache
     appstream-glib
     desktop-file-utils
diff --git a/pkgs/applications/misc/citations/default.nix b/pkgs/applications/misc/citations/default.nix
index d03f6b4d95e9..5662df47d87d 100644
--- a/pkgs/applications/misc/citations/default.nix
+++ b/pkgs/applications/misc/citations/default.nix
@@ -14,7 +14,7 @@
 , rustPlatform
 , stdenv
 , testers
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "citations";
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     rustPlatform.cargoSetupHook
     rustPlatform.rust.cargo
     rustPlatform.rust.rustc
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/misc/dialect/default.nix b/pkgs/applications/misc/dialect/default.nix
index 8c04161844b1..52878435bd79 100644
--- a/pkgs/applications/misc/dialect/default.nix
+++ b/pkgs/applications/misc/dialect/default.nix
@@ -1,6 +1,6 @@
 { lib
 , fetchFromGitHub
-, wrapGAppsHook4
+, wrapGAppsHook
 , python3
 , appstream-glib
 , blueprint-compiler
@@ -39,7 +39,7 @@ python3.pkgs.buildPythonApplication rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/misc/elastic/default.nix b/pkgs/applications/misc/elastic/default.nix
index 316df2e02d4a..5afe5c29d457 100644
--- a/pkgs/applications/misc/elastic/default.nix
+++ b/pkgs/applications/misc/elastic/default.nix
@@ -10,7 +10,7 @@
 , libadwaita
 , gtksourceview5
 , blueprint-compiler
-, wrapGAppsHook4
+, wrapGAppsHook
 , appstream-glib
 , desktop-file-utils
 , template-glib
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     ninja
     vala
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
     appstream-glib
     desktop-file-utils
     blueprint-compiler
diff --git a/pkgs/applications/misc/furtherance/default.nix b/pkgs/applications/misc/furtherance/default.nix
index 1d1772dd6727..a400ff7c4744 100644
--- a/pkgs/applications/misc/furtherance/default.nix
+++ b/pkgs/applications/misc/furtherance/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, rustPlatform, appstream-glib, desktop-file-utils
-, glib, libadwaita, meson, ninja, pkg-config, wrapGAppsHook4, dbus , gtk4, sqlite }:
+, glib, libadwaita, meson, ninja, pkg-config, wrapGAppsHook, dbus , gtk4, sqlite }:
 
 stdenv.mkDerivation rec {
   pname = "furtherance";
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     rustPlatform.cargoSetupHook
     rustPlatform.rust.cargo
     rustPlatform.rust.rustc
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/misc/gnome-extension-manager/default.nix b/pkgs/applications/misc/gnome-extension-manager/default.nix
index 05e7e73b4913..17260d5e552d 100644
--- a/pkgs/applications/misc/gnome-extension-manager/default.nix
+++ b/pkgs/applications/misc/gnome-extension-manager/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , lib
 , fetchFromGitHub
-, wrapGAppsHook4
+, wrapGAppsHook
 , libadwaita
 , meson
 , ninja
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     python3
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/misc/gnome-firmware/default.nix b/pkgs/applications/misc/gnome-firmware/default.nix
index c1cd58a50e47..e367f7df3923 100644
--- a/pkgs/applications/misc/gnome-firmware/default.nix
+++ b/pkgs/applications/misc/gnome-firmware/default.nix
@@ -15,7 +15,7 @@
 , pkg-config
 , systemd
 , help2man
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/misc/gnome-frog/default.nix b/pkgs/applications/misc/gnome-frog/default.nix
index de12d9751287..929d04ad8e23 100644
--- a/pkgs/applications/misc/gnome-frog/default.nix
+++ b/pkgs/applications/misc/gnome-frog/default.nix
@@ -2,7 +2,7 @@
 , lib
 , fetchFromGitHub
 , python3Packages
-, wrapGAppsHook4
+, wrapGAppsHook
 , gtk4
 , meson
 , ninja
@@ -50,7 +50,7 @@ python3Packages.buildPythonApplication rec {
     ninja
     pkg-config
     glib
-    wrapGAppsHook4
+    wrapGAppsHook
     gobject-introspection
   ];
 
diff --git a/pkgs/applications/misc/gnome-secrets/default.nix b/pkgs/applications/misc/gnome-secrets/default.nix
index 676a19641bdb..e9ba60a6dfc8 100644
--- a/pkgs/applications/misc/gnome-secrets/default.nix
+++ b/pkgs/applications/misc/gnome-secrets/default.nix
@@ -5,7 +5,7 @@
 , gettext
 , fetchFromGitLab
 , python3Packages
-, wrapGAppsHook4
+, wrapGAppsHook
 , gtk4
 , glib
 , gdk-pixbuf
@@ -32,7 +32,7 @@ python3Packages.buildPythonApplication rec {
     ninja
     gettext
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
     desktop-file-utils
     appstream-glib
     gobject-introspection
diff --git a/pkgs/applications/misc/gradience/default.nix b/pkgs/applications/misc/gradience/default.nix
index 762408097108..471a112a5063 100644
--- a/pkgs/applications/misc/gradience/default.nix
+++ b/pkgs/applications/misc/gradience/default.nix
@@ -1,7 +1,7 @@
 { stdenv
 , lib
 , fetchFromGitHub
-, wrapGAppsHook4
+, wrapGAppsHook
 , meson
 , ninja
 , pkg-config
@@ -45,7 +45,7 @@ python3Packages.buildPythonApplication rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
     sassc
   ];
 
diff --git a/pkgs/applications/misc/junction/default.nix b/pkgs/applications/misc/junction/default.nix
index c1d3ff263c0d..6f919d287622 100644
--- a/pkgs/applications/misc/junction/default.nix
+++ b/pkgs/applications/misc/junction/default.nix
@@ -8,7 +8,7 @@
 , meson
 , ninja
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , gjs
 , gtk4
 , libadwaita
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/misc/metadata-cleaner/default.nix b/pkgs/applications/misc/metadata-cleaner/default.nix
index 8d88612b728b..c8f1cd7fc839 100644
--- a/pkgs/applications/misc/metadata-cleaner/default.nix
+++ b/pkgs/applications/misc/metadata-cleaner/default.nix
@@ -13,7 +13,7 @@
 , ninja
 , pkg-config
 , poppler_gi
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -39,7 +39,7 @@ python3.pkgs.buildPythonApplication rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/misc/notejot/default.nix b/pkgs/applications/misc/notejot/default.nix
index 798c15fffde9..13d60d595cbc 100644
--- a/pkgs/applications/misc/notejot/default.nix
+++ b/pkgs/applications/misc/notejot/default.nix
@@ -11,7 +11,7 @@
 , nix-update-script
 , pkg-config
 , vala
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     vala
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/misc/raider/default.nix b/pkgs/applications/misc/raider/default.nix
index cf368fbe79dc..2d714c8a5dd7 100644
--- a/pkgs/applications/misc/raider/default.nix
+++ b/pkgs/applications/misc/raider/default.nix
@@ -13,7 +13,7 @@
 , ninja
 , pkg-config
 , stdenv
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 stdenv.mkDerivation rec {
   pname = "raider";
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
   ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     mesonEmulatorHook
   ];
diff --git a/pkgs/applications/misc/tuba/default.nix b/pkgs/applications/misc/tuba/default.nix
index f98a5d0c3e98..ee18539974eb 100644
--- a/pkgs/applications/misc/tuba/default.nix
+++ b/pkgs/applications/misc/tuba/default.nix
@@ -6,7 +6,7 @@
 , ninja
 , python3
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , desktop-file-utils
 , gtk4
 , libadwaita
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     pkg-config
     vala
     python3
-    wrapGAppsHook4
+    wrapGAppsHook
     desktop-file-utils
   ];
 
diff --git a/pkgs/applications/misc/valent/default.nix b/pkgs/applications/misc/valent/default.nix
index 4f6ebc1813a3..f54fd782d062 100644
--- a/pkgs/applications/misc/valent/default.nix
+++ b/pkgs/applications/misc/valent/default.nix
@@ -6,7 +6,7 @@
 , ninja
 , pkg-config
 , vala
-, wrapGAppsHook4
+, wrapGAppsHook
 , evolution-data-server-gtk4
 , glib
 , glib-networking
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     vala
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/misc/watchmate/default.nix b/pkgs/applications/misc/watchmate/default.nix
index db1faf246373..293c38575556 100644
--- a/pkgs/applications/misc/watchmate/default.nix
+++ b/pkgs/applications/misc/watchmate/default.nix
@@ -7,7 +7,7 @@
 , bluez
 , dbus
 , openssl
-, wrapGAppsHook4
+, wrapGAppsHook
 , glib
 }:
 
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
     glib
   ];
   buildInputs = [
diff --git a/pkgs/applications/misc/wordbook/default.nix b/pkgs/applications/misc/wordbook/default.nix
index 757fed5265f2..5bc84caf2496 100644
--- a/pkgs/applications/misc/wordbook/default.nix
+++ b/pkgs/applications/misc/wordbook/default.nix
@@ -10,7 +10,7 @@
 , librsvg
 , espeak-ng
 , gobject-introspection
-, wrapGAppsHook4
+, wrapGAppsHook
 , appstream-glib
 , desktop-file-utils
 }:
@@ -31,7 +31,7 @@ python3.pkgs.buildPythonApplication rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
     appstream-glib
     desktop-file-utils
     gobject-introspection
diff --git a/pkgs/applications/networking/feedreaders/newsflash/default.nix b/pkgs/applications/networking/feedreaders/newsflash/default.nix
index d1dba70e9044..1143314f8b25 100644
--- a/pkgs/applications/networking/feedreaders/newsflash/default.nix
+++ b/pkgs/applications/networking/feedreaders/newsflash/default.nix
@@ -5,7 +5,7 @@
 , meson
 , ninja
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , gdk-pixbuf
 , glib
 , gtk4
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
 
     # Provides setup hook to fix "Unrecognized image file format"
     gdk-pixbuf
diff --git a/pkgs/applications/networking/giara/default.nix b/pkgs/applications/networking/giara/default.nix
index 3e10a61a63f4..516841f97c2d 100644
--- a/pkgs/applications/networking/giara/default.nix
+++ b/pkgs/applications/networking/giara/default.nix
@@ -6,7 +6,7 @@
 , pkg-config
 , ninja
 , python3
-, wrapGAppsHook4
+, wrapGAppsHook
 , gtk4
 , gdk-pixbuf
 , webkitgtk
@@ -36,7 +36,7 @@ python3.pkgs.buildPythonApplication rec {
     gobject-introspection
     pkg-config
     ninja
-    wrapGAppsHook4
+    wrapGAppsHook
     blueprint-compiler
   ];
 
diff --git a/pkgs/applications/networking/instant-messengers/flare-signal/default.nix b/pkgs/applications/networking/instant-messengers/flare-signal/default.nix
index 2cc643439b80..d1450bca7c96 100644
--- a/pkgs/applications/networking/instant-messengers/flare-signal/default.nix
+++ b/pkgs/applications/networking/instant-messengers/flare-signal/default.nix
@@ -9,7 +9,7 @@
 , libadwaita
 , rustPlatform
 , desktop-file-utils
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
   ] ++ (with rustPlatform; [
     cargoSetupHook
     rust.cargo
diff --git a/pkgs/applications/networking/instant-messengers/fractal-next/default.nix b/pkgs/applications/networking/instant-messengers/fractal-next/default.nix
index 3a2d5da373d6..4baeaf89078f 100644
--- a/pkgs/applications/networking/instant-messengers/fractal-next/default.nix
+++ b/pkgs/applications/networking/instant-messengers/fractal-next/default.nix
@@ -18,7 +18,7 @@
 , openssl
 , pipewire
 , libshumate
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     rustPlatform.rust.rustc
     desktop-file-utils
     appstream-glib
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/networking/p2p/fragments/default.nix b/pkgs/applications/networking/p2p/fragments/default.nix
index 932cfbbbe3a2..4c6baed5323a 100644
--- a/pkgs/applications/networking/p2p/fragments/default.nix
+++ b/pkgs/applications/networking/p2p/fragments/default.nix
@@ -16,7 +16,7 @@
 , rustPlatform
 , sqlite
 , transmission
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 
 let
@@ -55,7 +55,7 @@ in stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
   ] ++ (with rustPlatform; [
     cargoSetupHook
     rust.cargo
diff --git a/pkgs/applications/networking/p2p/torrential/default.nix b/pkgs/applications/networking/p2p/torrential/default.nix
index cfc10c3f7466..0ca408044c9f 100644
--- a/pkgs/applications/networking/p2p/torrential/default.nix
+++ b/pkgs/applications/networking/p2p/torrential/default.nix
@@ -8,7 +8,7 @@
 , pkg-config
 , python3
 , vala
-, wrapGAppsHook4
+, wrapGAppsHook
 , curl
 , dht
 , glib
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     pkg-config
     python3
     vala
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/networking/sync/celeste/default.nix b/pkgs/applications/networking/sync/celeste/default.nix
index 0e0b36263831..edc8881c5333 100644
--- a/pkgs/applications/networking/sync/celeste/default.nix
+++ b/pkgs/applications/networking/sync/celeste/default.nix
@@ -6,7 +6,7 @@
 , substituteAll
 , fetchpatch
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , cairo
 , gdk-pixbuf
 , glib
@@ -82,7 +82,7 @@ in rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [
     pkg-config
     rustPlatform.bindgenHook
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/networking/warp/default.nix b/pkgs/applications/networking/warp/default.nix
index 4ae189595aab..3bd856c2f614 100644
--- a/pkgs/applications/networking/warp/default.nix
+++ b/pkgs/applications/networking/warp/default.nix
@@ -9,7 +9,7 @@
 , pkg-config
 , python3
 , rustPlatform
-, wrapGAppsHook4
+, wrapGAppsHook
 , glib
 , gtk4
 , libadwaita
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     python3
-    wrapGAppsHook4
+    wrapGAppsHook
   ] ++ (with rustPlatform; [
     cargoSetupHook
     rust.cargo
diff --git a/pkgs/applications/office/banking/default.nix b/pkgs/applications/office/banking/default.nix
index 1874521cb0cc..5d43e83213e4 100644
--- a/pkgs/applications/office/banking/default.nix
+++ b/pkgs/applications/office/banking/default.nix
@@ -9,7 +9,7 @@
 , meson
 , ninja
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , gobject-introspection
 , libadwaita
 , librsvg
@@ -40,7 +40,7 @@ python3.pkgs.buildPythonApplication rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
     gobject-introspection
     gtk4 # for gtk4-update-icon-cache
   ];
diff --git a/pkgs/applications/office/endeavour/default.nix b/pkgs/applications/office/endeavour/default.nix
index 09442c8b56ba..3cf2a3a66dc5 100644
--- a/pkgs/applications/office/endeavour/default.nix
+++ b/pkgs/applications/office/endeavour/default.nix
@@ -4,7 +4,7 @@
 , meson
 , ninja
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , gettext
 , gnome
 , glib
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     gettext
-    wrapGAppsHook4
+    wrapGAppsHook
     itstool
   ];
 
diff --git a/pkgs/applications/office/iotas/default.nix b/pkgs/applications/office/iotas/default.nix
index 532880f9e7b3..8e4ef56e9f7c 100644
--- a/pkgs/applications/office/iotas/default.nix
+++ b/pkgs/applications/office/iotas/default.nix
@@ -5,7 +5,7 @@
 , ninja
 , pkg-config
 , gobject-introspection
-, wrapGAppsHook4
+, wrapGAppsHook
 , appstream-glib
 , desktop-file-utils
 , glib
@@ -35,7 +35,7 @@ python3.pkgs.buildPythonApplication rec {
     ninja
     pkg-config
     gobject-introspection
-    wrapGAppsHook4
+    wrapGAppsHook
     appstream-glib
     desktop-file-utils
   ];
diff --git a/pkgs/applications/office/karlender/default.nix b/pkgs/applications/office/karlender/default.nix
index 84777373d2d5..11d201ae6604 100644
--- a/pkgs/applications/office/karlender/default.nix
+++ b/pkgs/applications/office/karlender/default.nix
@@ -4,7 +4,7 @@
 , pkg-config
 , gtk4
 , libadwaita
-, wrapGAppsHook4
+, wrapGAppsHook
 , glib
 , tzdata
 }:
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
     glib
   ];
 
diff --git a/pkgs/applications/office/khronos/default.nix b/pkgs/applications/office/khronos/default.nix
index 26a435203582..8875b7bbd37e 100644
--- a/pkgs/applications/office/khronos/default.nix
+++ b/pkgs/applications/office/khronos/default.nix
@@ -12,7 +12,7 @@
 , json-glib
 , libadwaita
 , libgee
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     ninja
     vala
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/office/paper-note/default.nix b/pkgs/applications/office/paper-note/default.nix
index e9fdd485befd..7b68df49313c 100644
--- a/pkgs/applications/office/paper-note/default.nix
+++ b/pkgs/applications/office/paper-note/default.nix
@@ -10,7 +10,7 @@
 , libadwaita
 , gtksourceview5
 , blueprint-compiler
-, wrapGAppsHook4
+, wrapGAppsHook
 , appstream-glib
 , desktop-file-utils
 }:
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     ninja
     vala
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
     appstream-glib
     desktop-file-utils
     blueprint-compiler
diff --git a/pkgs/applications/science/misc/bada-bib/default.nix b/pkgs/applications/science/misc/bada-bib/default.nix
index 7ad542402b58..244262657d24 100644
--- a/pkgs/applications/science/misc/bada-bib/default.nix
+++ b/pkgs/applications/science/misc/bada-bib/default.nix
@@ -15,7 +15,7 @@
 , libxml2
 , pkg-config
 , python3Packages
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -37,7 +37,7 @@ python3Packages.buildPythonApplication rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/terminal-emulators/gnome-console/default.nix b/pkgs/applications/terminal-emulators/gnome-console/default.nix
index 460b6426cdfc..60c57bb28980 100644
--- a/pkgs/applications/terminal-emulators/gnome-console/default.nix
+++ b/pkgs/applications/terminal-emulators/gnome-console/default.nix
@@ -12,7 +12,7 @@
 , meson
 , ninja
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , nixosTests
 }:
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/video/celluloid/default.nix b/pkgs/applications/video/celluloid/default.nix
index 1248fec027d2..4d1c5bd307ad 100644
--- a/pkgs/applications/video/celluloid/default.nix
+++ b/pkgs/applications/video/celluloid/default.nix
@@ -13,7 +13,7 @@
 , nix-update-script
 , pkg-config
 , python3
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     python3
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/video/clapper/default.nix b/pkgs/applications/video/clapper/default.nix
index 9e8e88ecfbf3..0934285a98e2 100644
--- a/pkgs/applications/video/clapper/default.nix
+++ b/pkgs/applications/video/clapper/default.nix
@@ -12,7 +12,7 @@
 , desktop-file-utils
 , makeWrapper
 , shared-mime-info
-, wrapGAppsHook4
+, wrapGAppsHook
 , meson
 , gjs
 , gtk4
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     pkg-config
     python3
     shared-mime-info # for update-mime-database
-    wrapGAppsHook4 # for gsettings
+    wrapGAppsHook # for gsettings
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/video/kooha/default.nix b/pkgs/applications/video/kooha/default.nix
index 91ead29833b1..0c4bc7e15ba2 100644
--- a/pkgs/applications/video/kooha/default.nix
+++ b/pkgs/applications/video/kooha/default.nix
@@ -15,7 +15,7 @@
 , pkg-config
 , rustPlatform
 , wayland
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     rustPlatform.cargoSetupHook
     rustPlatform.rust.cargo
     rustPlatform.rust.rustc
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/video/showmethekey/default.nix b/pkgs/applications/video/showmethekey/default.nix
index b02d6e6e31fc..67218d5a269d 100644
--- a/pkgs/applications/video/showmethekey/default.nix
+++ b/pkgs/applications/video/showmethekey/default.nix
@@ -7,7 +7,7 @@
 , json-glib
 , libinput
 , gtk4
-, wrapGAppsHook4
+, wrapGAppsHook
 , libxkbcommon
 , pkg-config
 }:
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     ninja
     json-glib
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/applications/video/video-trimmer/default.nix b/pkgs/applications/video/video-trimmer/default.nix
index 5df2e3c157bf..ea18d6e02a7f 100644
--- a/pkgs/applications/video/video-trimmer/default.nix
+++ b/pkgs/applications/video/video-trimmer/default.nix
@@ -4,7 +4,7 @@
 , rustPlatform
 , pkg-config
 , meson
-, wrapGAppsHook4
+, wrapGAppsHook
 , desktop-file-utils
 , blueprint-compiler
 , ninja
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     meson
-    wrapGAppsHook4
+    wrapGAppsHook
     desktop-file-utils
     blueprint-compiler
     ninja
diff --git a/pkgs/applications/virtualization/pods/default.nix b/pkgs/applications/virtualization/pods/default.nix
index 7ae492b860ad..76886c100646 100644
--- a/pkgs/applications/virtualization/pods/default.nix
+++ b/pkgs/applications/virtualization/pods/default.nix
@@ -8,7 +8,7 @@
 , ninja
 , pkg-config
 , rustPlatform
-, wrapGAppsHook4
+, wrapGAppsHook
 , gtksourceview5
 , libadwaita
 , libpanel
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     rustPlatform.cargoSetupHook
     rustPlatform.rust.cargo
     rustPlatform.rust.rustc
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
index 0cd457ad2abd..72adc432e4c2 100644
--- a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
+++ b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
@@ -4,7 +4,6 @@
 , makeWrapper
 , gobject-introspection
 , isGraphical ? true
-, gtk3
 , librsvg
 , dconf
 , callPackage
diff --git a/pkgs/desktops/gnome/apps/ghex/default.nix b/pkgs/desktops/gnome/apps/ghex/default.nix
index 96c1633b8da5..13052a6cb99c 100644
--- a/pkgs/desktops/gnome/apps/ghex/default.nix
+++ b/pkgs/desktops/gnome/apps/ghex/default.nix
@@ -17,7 +17,7 @@
 , atk
 , gobject-introspection
 , vala
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     gi-docgen
     gobject-introspection
     vala
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/desktops/gnome/apps/gnome-calendar/default.nix b/pkgs/desktops/gnome/apps/gnome-calendar/default.nix
index 3cd8ef3ba313..730566b57608 100644
--- a/pkgs/desktops/gnome/apps/gnome-calendar/default.nix
+++ b/pkgs/desktops/gnome/apps/gnome-calendar/default.nix
@@ -4,7 +4,7 @@
 , meson
 , ninja
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , libgweather
 , geoclue2
 , geocode-glib_2
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     pkg-config
     gettext
     libxml2
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/desktops/gnome/apps/gnome-characters/default.nix b/pkgs/desktops/gnome/apps/gnome-characters/default.nix
index 08f730595026..2c7add76d6f6 100644
--- a/pkgs/desktops/gnome/apps/gnome-characters/default.nix
+++ b/pkgs/desktops/gnome/apps/gnome-characters/default.nix
@@ -9,7 +9,7 @@
 , glib
 , gtk4
 , pango
-, wrapGAppsHook4
+, wrapGAppsHook
 , desktop-file-utils
 , gobject-introspection
 , gjs
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     desktop-file-utils
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
 
diff --git a/pkgs/desktops/gnome/apps/gnome-clocks/default.nix b/pkgs/desktops/gnome/apps/gnome-clocks/default.nix
index 4f9c2c158190..4f9ff3710d1e 100644
--- a/pkgs/desktops/gnome/apps/gnome-clocks/default.nix
+++ b/pkgs/desktops/gnome/apps/gnome-clocks/default.nix
@@ -5,7 +5,7 @@
 , ninja
 , gettext
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , itstool
 , desktop-file-utils
 , vala
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     pkg-config
     gettext
     itstool
-    wrapGAppsHook4
+    wrapGAppsHook
     desktop-file-utils
     libxml2
     gobject-introspection # for finding vapi files
diff --git a/pkgs/desktops/gnome/apps/gnome-logs/default.nix b/pkgs/desktops/gnome/apps/gnome-logs/default.nix
index 61cc39d61dfe..22722e894e1f 100644
--- a/pkgs/desktops/gnome/apps/gnome-logs/default.nix
+++ b/pkgs/desktops/gnome/apps/gnome-logs/default.nix
@@ -9,7 +9,7 @@
 , glib
 , gtk4
 , desktop-file-utils
-, wrapGAppsHook4
+, wrapGAppsHook
 , gettext
 , itstool
 , libadwaita
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
     gettext
     itstool
     libxml2
diff --git a/pkgs/desktops/gnome/apps/gnome-maps/default.nix b/pkgs/desktops/gnome/apps/gnome-maps/default.nix
index 7bbe0c331e2e..db165a3487f1 100644
--- a/pkgs/desktops/gnome/apps/gnome-maps/default.nix
+++ b/pkgs/desktops/gnome/apps/gnome-maps/default.nix
@@ -14,7 +14,7 @@
 , librest_1_0
 , libgweather
 , geoclue2
-, wrapGAppsHook4
+, wrapGAppsHook
 , desktop-file-utils
 , libshumate
 , libsecret
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
     gobject-introspection
     # For post install script
     desktop-file-utils
diff --git a/pkgs/desktops/gnome/apps/gnome-music/default.nix b/pkgs/desktops/gnome/apps/gnome-music/default.nix
index d66efad0728d..ac2930ddbf04 100644
--- a/pkgs/desktops/gnome/apps/gnome-music/default.nix
+++ b/pkgs/desktops/gnome/apps/gnome-music/default.nix
@@ -8,7 +8,7 @@
 , libxml2
 , python3
 , libnotify
-, wrapGAppsHook4
+, wrapGAppsHook
 , libmediaart
 , gobject-introspection
 , gnome-online-accounts
@@ -46,7 +46,7 @@ python3.pkgs.buildPythonApplication rec {
     itstool
     pkg-config
     libxml2
-    wrapGAppsHook4
+    wrapGAppsHook
     desktop-file-utils
     appstream-glib
     gobject-introspection
diff --git a/pkgs/desktops/gnome/apps/gnome-text-editor/default.nix b/pkgs/desktops/gnome/apps/gnome-text-editor/default.nix
index 52d8680fb104..9c93d074a36b 100644
--- a/pkgs/desktops/gnome/apps/gnome-text-editor/default.nix
+++ b/pkgs/desktops/gnome/apps/gnome-text-editor/default.nix
@@ -8,7 +8,7 @@
 , glib
 , gtksourceview5
 , gsettings-desktop-schemas
-, wrapGAppsHook4
+, wrapGAppsHook
 , ninja
 , gnome
 , cairo
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     python3
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/desktops/gnome/apps/gnome-weather/default.nix b/pkgs/desktops/gnome/apps/gnome-weather/default.nix
index 51582a96c651..953f180cfafe 100644
--- a/pkgs/desktops/gnome/apps/gnome-weather/default.nix
+++ b/pkgs/desktops/gnome/apps/gnome-weather/default.nix
@@ -5,7 +5,7 @@
 , gnome
 , gtk4
 , libadwaita
-, wrapGAppsHook4
+, wrapGAppsHook
 , gjs
 , gobject-introspection
 , libgweather
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     pkg-config
     meson
     ninja
-    wrapGAppsHook4
+    wrapGAppsHook
     python3
     gobject-introspection
     gjs
diff --git a/pkgs/desktops/gnome/apps/polari/default.nix b/pkgs/desktops/gnome/apps/polari/default.nix
index c81068477e36..3a3fa19b7d05 100644
--- a/pkgs/desktops/gnome/apps/polari/default.nix
+++ b/pkgs/desktops/gnome/apps/polari/default.nix
@@ -22,7 +22,7 @@
 , gobject-introspection
 , appstream-glib
 , gnome
-, wrapGAppsHook4
+, wrapGAppsHook
 , telepathy-logger
 , gspell
 , gsettings-desktop-schemas
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     pkg-config
     itstool
     gettext
-    wrapGAppsHook4
+    wrapGAppsHook
     libxml2
     desktop-file-utils
     gobject-introspection
diff --git a/pkgs/desktops/gnome/core/baobab/default.nix b/pkgs/desktops/gnome/core/baobab/default.nix
index d27c4947c33b..b5a423de1108 100644
--- a/pkgs/desktops/gnome/core/baobab/default.nix
+++ b/pkgs/desktops/gnome/core/baobab/default.nix
@@ -11,7 +11,7 @@
 , libadwaita
 , glib
 , libxml2
-, wrapGAppsHook4
+, wrapGAppsHook
 , itstool
 , gnome
 }:
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     vala
-    wrapGAppsHook4
+    wrapGAppsHook
     # Prevents “error: Package `libadwaita-1' not found in specified Vala API
     # directories or GObject-Introspection GIR directories” with strictDeps,
     # even though it should only be a runtime dependency.
diff --git a/pkgs/desktops/gnome/core/epiphany/default.nix b/pkgs/desktops/gnome/core/epiphany/default.nix
index 2c18f50dbd23..6cf34d9b0714 100644
--- a/pkgs/desktops/gnome/core/epiphany/default.nix
+++ b/pkgs/desktops/gnome/core/epiphany/default.nix
@@ -8,7 +8,7 @@
 , gtk4
 , glib
 , icu
-, wrapGAppsHook4
+, wrapGAppsHook
 , gnome
 , libportal-gtk4
 , libxml2
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
     buildPackages.glib
     buildPackages.gtk4
   ];
diff --git a/pkgs/desktops/gnome/core/gnome-bluetooth/default.nix b/pkgs/desktops/gnome/core/gnome-bluetooth/default.nix
index 6eddefc7c452..61cb1a22dfcf 100644
--- a/pkgs/desktops/gnome/core/gnome-bluetooth/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-bluetooth/default.nix
@@ -14,7 +14,7 @@
 , upower
 , itstool
 , libxml2
-, wrapGAppsHook4
+, wrapGAppsHook
 , libnotify
 , gsound
 , gobject-introspection
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     itstool
     pkg-config
     libxml2
-    wrapGAppsHook4
+    wrapGAppsHook
     gobject-introspection
     gtk-doc
     docbook-xsl-nons
diff --git a/pkgs/desktops/gnome/core/gnome-calculator/default.nix b/pkgs/desktops/gnome/core/gnome-calculator/default.nix
index 6d3d4b394f5e..f32d2ca1dcdb 100644
--- a/pkgs/desktops/gnome/core/gnome-calculator/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-calculator/default.nix
@@ -11,7 +11,7 @@
 , gtk4
 , glib
 , gtksourceview5
-, wrapGAppsHook4
+, wrapGAppsHook
 , gobject-introspection
 , gnome
 , mpfr
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     vala
     gettext
     itstool
-    wrapGAppsHook4
+    wrapGAppsHook
     gobject-introspection # for finding vapi files
   ];
 
diff --git a/pkgs/desktops/gnome/core/gnome-contacts/default.nix b/pkgs/desktops/gnome/core/gnome-contacts/default.nix
index a8e99ecec45e..e64f5860eebc 100644
--- a/pkgs/desktops/gnome/core/gnome-contacts/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-contacts/default.nix
@@ -14,7 +14,7 @@
 , gnome-desktop
 , gnome-online-accounts
 , qrencode
-, wrapGAppsHook4
+, wrapGAppsHook
 , folks
 , libxml2
 , gnome
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     docbook-xsl-nons
     docbook_xml_dtd_42
     desktop-file-utils
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/desktops/gnome/core/gnome-font-viewer/default.nix b/pkgs/desktops/gnome/core/gnome-font-viewer/default.nix
index 30fafeee2ae8..dd1072ffff5b 100644
--- a/pkgs/desktops/gnome/core/gnome-font-viewer/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-font-viewer/default.nix
@@ -11,7 +11,7 @@
 , gnome-desktop
 , libadwaita
 , fribidi
-, wrapGAppsHook4
+, wrapGAppsHook
 , gnome
 , harfbuzz
 }:
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     gettext
-    wrapGAppsHook4
+    wrapGAppsHook
     libxml2
     glib
   ];
diff --git a/pkgs/desktops/gnome/core/gnome-initial-setup/default.nix b/pkgs/desktops/gnome/core/gnome-initial-setup/default.nix
index 31950375369c..e5a4ee507a68 100644
--- a/pkgs/desktops/gnome/core/gnome-initial-setup/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-initial-setup/default.nix
@@ -6,7 +6,7 @@
 , meson
 , ninja
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , gnome
 , accountsservice
 , fontconfig
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     systemd
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/desktops/gnome/core/gnome-software/default.nix b/pkgs/desktops/gnome/core/gnome-software/default.nix
index c12e28945fc4..9b21a0a8dc4f 100644
--- a/pkgs/desktops/gnome/core/gnome-software/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-software/default.nix
@@ -7,7 +7,7 @@
 , ninja
 , gettext
 , gnome
-, wrapGAppsHook4
+, wrapGAppsHook
 , packagekit
 , ostree
 , glib
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     gettext
-    wrapGAppsHook4
+    wrapGAppsHook
     libxslt
     docbook_xml_dtd_42
     docbook_xml_dtd_43
diff --git a/pkgs/desktops/gnome/core/gnome-tour/default.nix b/pkgs/desktops/gnome/core/gnome-tour/default.nix
index c471417d6165..161f02434885 100644
--- a/pkgs/desktops/gnome/core/gnome-tour/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-tour/default.nix
@@ -11,7 +11,7 @@
 , gdk-pixbuf
 , desktop-file-utils
 , appstream-glib
-, wrapGAppsHook4
+, wrapGAppsHook
 , python3
 , gnome
 , libadwaita
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     python3
     rustPlatform.cargoSetupHook
     rustc
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/desktops/gnome/core/mutter/default.nix b/pkgs/desktops/gnome/core/mutter/default.nix
index 76228560bba1..361c50cba4ef 100644
--- a/pkgs/desktops/gnome/core/mutter/default.nix
+++ b/pkgs/desktops/gnome/core/mutter/default.nix
@@ -52,7 +52,7 @@
 , gnome-settings-daemon
 , xorgserver
 , python3
-, wrapGAppsHook4
+, wrapGAppsHook
 , gi-docgen
 , sysprof
 , libsysprof-capture
@@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     xvfb-run
     pkg-config
     python3
-    wrapGAppsHook4
+    wrapGAppsHook
     gi-docgen
     xorgserver
   ];
diff --git a/pkgs/desktops/gnome/core/nautilus/default.nix b/pkgs/desktops/gnome/core/nautilus/default.nix
index b0832180b38d..6f24c5e614d9 100644
--- a/pkgs/desktops/gnome/core/nautilus/default.nix
+++ b/pkgs/desktops/gnome/core/nautilus/default.nix
@@ -10,7 +10,7 @@
 , gettext
 , libxml2
 , desktop-file-utils
-, wrapGAppsHook4
+, wrapGAppsHook
 , gtk4
 , libadwaita
 , libportal-gtk4
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
     pkg-config
     gi-docgen
     docbook-xsl-nons
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/desktops/gnome/core/zenity/default.nix b/pkgs/desktops/gnome/core/zenity/default.nix
index b5968f92f3d7..835c2428539d 100644
--- a/pkgs/desktops/gnome/core/zenity/default.nix
+++ b/pkgs/desktops/gnome/core/zenity/default.nix
@@ -10,7 +10,7 @@
 , gettext
 , libadwaita
 , itstool
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     gettext
     itstool
     libxml2
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/desktops/gnome/games/gnome-chess/default.nix b/pkgs/desktops/gnome/games/gnome-chess/default.nix
index 43b4628d2bb6..26345db0a613 100644
--- a/pkgs/desktops/gnome/games/gnome-chess/default.nix
+++ b/pkgs/desktops/gnome/games/gnome-chess/default.nix
@@ -6,7 +6,7 @@
 , vala
 , pkg-config
 , desktop-file-utils
-, wrapGAppsHook4
+, wrapGAppsHook
 , gobject-introspection
 , gettext
 , itstool
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     itstool
     libxml2
     desktop-file-utils
-    wrapGAppsHook4
+    wrapGAppsHook
     gobject-introspection
   ];
 
diff --git a/pkgs/desktops/pantheon/apps/elementary-calculator/default.nix b/pkgs/desktops/pantheon/apps/elementary-calculator/default.nix
index b8c4c2035098..7577b9192196 100644
--- a/pkgs/desktops/pantheon/apps/elementary-calculator/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-calculator/default.nix
@@ -7,7 +7,7 @@
 , pkg-config
 , python3
 , vala
-, wrapGAppsHook4
+, wrapGAppsHook
 , granite7
 , gtk4
 , libgee
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     pkg-config
     python3
     vala
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/desktops/pantheon/apps/elementary-iconbrowser/default.nix b/pkgs/desktops/pantheon/apps/elementary-iconbrowser/default.nix
index 69d52292f28b..741c3515b6ed 100644
--- a/pkgs/desktops/pantheon/apps/elementary-iconbrowser/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-iconbrowser/default.nix
@@ -7,7 +7,7 @@
 , pkg-config
 , python3
 , vala
-, wrapGAppsHook4
+, wrapGAppsHook
 , elementary-gtk-theme
 , elementary-icon-theme
 , glib
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     pkg-config
     python3
     vala
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/desktops/pantheon/apps/elementary-music/default.nix b/pkgs/desktops/pantheon/apps/elementary-music/default.nix
index b38e315ac773..b78077782995 100644
--- a/pkgs/desktops/pantheon/apps/elementary-music/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-music/default.nix
@@ -7,7 +7,7 @@
 , pkg-config
 , python3
 , vala
-, wrapGAppsHook4
+, wrapGAppsHook
 , elementary-gtk-theme
 , elementary-icon-theme
 , glib
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     pkg-config
     python3
     vala
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/desktops/pantheon/apps/sideload/default.nix b/pkgs/desktops/pantheon/apps/sideload/default.nix
index 622e935e1c2b..b62dc16b8217 100644
--- a/pkgs/desktops/pantheon/apps/sideload/default.nix
+++ b/pkgs/desktops/pantheon/apps/sideload/default.nix
@@ -14,7 +14,7 @@
 , python3
 , vala
 , libxml2
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     pkg-config
     python3
     vala
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/desktops/pantheon/desktop/elementary-onboarding/default.nix b/pkgs/desktops/pantheon/desktop/elementary-onboarding/default.nix
index 27847245991e..785d19316e76 100644
--- a/pkgs/desktops/pantheon/desktop/elementary-onboarding/default.nix
+++ b/pkgs/desktops/pantheon/desktop/elementary-onboarding/default.nix
@@ -7,7 +7,7 @@
 , pkg-config
 , python3
 , vala
-, wrapGAppsHook4
+, wrapGAppsHook
 , appcenter
 , elementary-settings-daemon
 , glib
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     pkg-config
     python3
     vala
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/desktops/pantheon/desktop/elementary-shortcut-overlay/default.nix b/pkgs/desktops/pantheon/desktop/elementary-shortcut-overlay/default.nix
index f249a091572b..ab7299260309 100644
--- a/pkgs/desktops/pantheon/desktop/elementary-shortcut-overlay/default.nix
+++ b/pkgs/desktops/pantheon/desktop/elementary-shortcut-overlay/default.nix
@@ -11,7 +11,7 @@
 , glib
 , granite7
 , libgee
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     vala
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/desktops/pantheon/granite/7/default.nix b/pkgs/desktops/pantheon/granite/7/default.nix
index 0903dc697096..3580deca4aec 100644
--- a/pkgs/desktops/pantheon/granite/7/default.nix
+++ b/pkgs/desktops/pantheon/granite/7/default.nix
@@ -13,7 +13,7 @@
 , gettext
 , gsettings-desktop-schemas
 , gobject-introspection
-, wrapGAppsHook4
+, wrapGAppsHook
 }:
 
 stdenv.mkDerivation rec {
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     pkg-config
     python3
     vala
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/desktops/pantheon/services/xdg-desktop-portal-pantheon/default.nix b/pkgs/desktops/pantheon/services/xdg-desktop-portal-pantheon/default.nix
index 8be2adad40f4..248075ae1f3f 100644
--- a/pkgs/desktops/pantheon/services/xdg-desktop-portal-pantheon/default.nix
+++ b/pkgs/desktops/pantheon/services/xdg-desktop-portal-pantheon/default.nix
@@ -6,7 +6,7 @@
 , ninja
 , pkg-config
 , vala
-, wrapGAppsHook4
+, wrapGAppsHook
 , glib
 , granite7
 , gtk4
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     vala
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/development/libraries/gcr/4.nix b/pkgs/development/libraries/gcr/4.nix
index 650d87958c5e..d91ebf98c7cf 100644
--- a/pkgs/development/libraries/gcr/4.nix
+++ b/pkgs/development/libraries/gcr/4.nix
@@ -16,7 +16,7 @@
 , openssh
 , systemd
 , gobject-introspection
-, wrapGAppsHook4
+, wrapGAppsHook
 , vala
 , gi-docgen
 , gnome
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     gettext
     gobject-introspection
     gi-docgen
-    wrapGAppsHook4
+    wrapGAppsHook
     vala
     gi-docgen
     shared-mime-info
diff --git a/pkgs/development/libraries/gssdp/tools.nix b/pkgs/development/libraries/gssdp/tools.nix
index 5fcd0219a945..d61a7774ad82 100644
--- a/pkgs/development/libraries/gssdp/tools.nix
+++ b/pkgs/development/libraries/gssdp/tools.nix
@@ -4,7 +4,7 @@
 , meson
 , ninja
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , gssdp_1_6
 , gtk4
 , libsoup_3
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/development/libraries/malcontent/ui.nix b/pkgs/development/libraries/malcontent/ui.nix
index 8969d1e13428..93636302d261 100644
--- a/pkgs/development/libraries/malcontent/ui.nix
+++ b/pkgs/development/libraries/malcontent/ui.nix
@@ -4,7 +4,7 @@
 , pkg-config
 , gobject-introspection
 , itstool
-, wrapGAppsHook4
+, wrapGAppsHook
 , glib
 , accountsservice
 , dbus
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     gobject-introspection
     itstool
     desktop-file-utils
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/development/libraries/xdg-desktop-portal-gnome/default.nix b/pkgs/development/libraries/xdg-desktop-portal-gnome/default.nix
index 766f944f15a1..31f5f8863c31 100644
--- a/pkgs/development/libraries/xdg-desktop-portal-gnome/default.nix
+++ b/pkgs/development/libraries/xdg-desktop-portal-gnome/default.nix
@@ -4,7 +4,7 @@
 , meson
 , ninja
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , fontconfig
 , glib
 , gsettings-desktop-schemas
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/development/tools/ashpd-demo/default.nix b/pkgs/development/tools/ashpd-demo/default.nix
index 2103d74e072a..d8a7ef23f6fe 100644
--- a/pkgs/development/tools/ashpd-demo/default.nix
+++ b/pkgs/development/tools/ashpd-demo/default.nix
@@ -15,7 +15,7 @@
 , glibc
 , pipewire
 , wayland
-, wrapGAppsHook4
+, wrapGAppsHook
 , desktop-file-utils
 }:
 
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     rustPlatform.rust.cargo
     rustPlatform.cargoSetupHook
     rustPlatform.rust.rustc
-    wrapGAppsHook4
+    wrapGAppsHook
     rustPlatform.bindgenHook
     desktop-file-utils
     glib # for glib-compile-schemas
diff --git a/pkgs/development/tools/misc/d-spy/default.nix b/pkgs/development/tools/misc/d-spy/default.nix
index e89bad9ce490..f9a9542e52d5 100644
--- a/pkgs/development/tools/misc/d-spy/default.nix
+++ b/pkgs/development/tools/misc/d-spy/default.nix
@@ -9,7 +9,7 @@
 , meson
 , ninja
 , pkg-config
-, wrapGAppsHook4
+, wrapGAppsHook
 , gnome
 }:
 
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     desktop-file-utils
-    wrapGAppsHook4
+    wrapGAppsHook
     gettext
     glib
   ];
diff --git a/pkgs/development/tools/profiling/sysprof/default.nix b/pkgs/development/tools/profiling/sysprof/default.nix
index 94293fe85295..4fa937acda16 100644
--- a/pkgs/development/tools/profiling/sysprof/default.nix
+++ b/pkgs/development/tools/profiling/sysprof/default.nix
@@ -17,7 +17,7 @@
 , polkit
 , shared-mime-info
 , systemd
-, wrapGAppsHook4
+, wrapGAppsHook
 , gnome
 }:
 
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     shared-mime-info
-    wrapGAppsHook4
+    wrapGAppsHook
   ];
 
   buildInputs = [
diff --git a/pkgs/tools/filesystems/eiciel/default.nix b/pkgs/tools/filesystems/eiciel/default.nix
index dff1700d73fc..732059fa6b79 100644
--- a/pkgs/tools/filesystems/eiciel/default.nix
+++ b/pkgs/tools/filesystems/eiciel/default.nix
@@ -9,7 +9,7 @@
 , ninja
 , pkg-config
 , itstool
-, wrapGAppsHook4
+, wrapGAppsHook
 , gtk4
 }:
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     itstool
-    wrapGAppsHook4
+    wrapGAppsHook
     gtk4
   ];
 
diff --git a/pkgs/tools/graphics/dippi/default.nix b/pkgs/tools/graphics/dippi/default.nix
index 9e3cc25327f8..514cda89f2e6 100644
--- a/pkgs/tools/graphics/dippi/default.nix
+++ b/pkgs/tools/graphics/dippi/default.nix
@@ -10,7 +10,7 @@
 , gtk3
 , gtk4
 , libadwaita
-, wrapGAppsHook4
+, wrapGAppsHook
 , appstream-glib
 , desktop-file-utils
 }:
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     ninja
     vala
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
     appstream-glib
     desktop-file-utils
     # For post_install.py
diff --git a/pkgs/tools/graphics/dynamic-wallpaper/default.nix b/pkgs/tools/graphics/dynamic-wallpaper/default.nix
index 0a52d19bf441..8ce5fb9a1ea2 100644
--- a/pkgs/tools/graphics/dynamic-wallpaper/default.nix
+++ b/pkgs/tools/graphics/dynamic-wallpaper/default.nix
@@ -5,7 +5,7 @@
 , ninja
 , pkg-config
 , blueprint-compiler
-, wrapGAppsHook4
+, wrapGAppsHook
 , appstream-glib
 , desktop-file-utils
 , glib
@@ -31,7 +31,7 @@ python3.pkgs.buildPythonApplication rec {
     ninja
     pkg-config
     blueprint-compiler
-    wrapGAppsHook4
+    wrapGAppsHook
     appstream-glib
     desktop-file-utils
   ];
diff --git a/pkgs/tools/misc/czkawka/default.nix b/pkgs/tools/misc/czkawka/default.nix
index 4711a2f3dc39..520cb9702326 100644
--- a/pkgs/tools/misc/czkawka/default.nix
+++ b/pkgs/tools/misc/czkawka/default.nix
@@ -8,7 +8,7 @@
 , gdk-pixbuf
 , atk
 , gtk4
-, wrapGAppsHook4
+, wrapGAppsHook
 , gobject-introspection
 , xvfb-run
 , testers
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     pkg-config
-    wrapGAppsHook4
+    wrapGAppsHook
     gobject-introspection
   ];
 
diff --git a/pkgs/tools/networking/iwgtk/default.nix b/pkgs/tools/networking/iwgtk/default.nix
index 0c72c41ce626..c0d83938e110 100644
--- a/pkgs/tools/networking/iwgtk/default.nix
+++ b/pkgs/tools/networking/iwgtk/default.nix
@@ -5,7 +5,7 @@
 , ninja
 , pkg-config
 , scdoc
-, wrapGAppsHook4
+, wrapGAppsHook
 , gtk4
 , qrencode
 }:
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   # patch systemd service to pass necessary environments and use absolute paths
   patches = [ ./systemd-service.patch ];
 
-  nativeBuildInputs = [ meson ninja pkg-config scdoc wrapGAppsHook4 ];
+  nativeBuildInputs = [ meson ninja pkg-config scdoc wrapGAppsHook ];
 
   buildInputs = [ gtk4 qrencode ];
 
diff --git a/pkgs/tools/networking/whatip/default.nix b/pkgs/tools/networking/whatip/default.nix
index 735936a4da41..58a2e645675e 100644
--- a/pkgs/tools/networking/whatip/default.nix
+++ b/pkgs/tools/networking/whatip/default.nix
@@ -10,7 +10,7 @@
 , librsvg
 , blueprint-compiler
 , gobject-introspection
-, wrapGAppsHook4
+, wrapGAppsHook
 , appstream-glib
 , desktop-file-utils
 }:
@@ -34,7 +34,7 @@ python3.pkgs.buildPythonApplication rec {
     ninja
     pkg-config
     blueprint-compiler
-    wrapGAppsHook4
+    wrapGAppsHook
     appstream-glib
     desktop-file-utils
   ];
diff --git a/pkgs/tools/text/textpieces/default.nix b/pkgs/tools/text/textpieces/default.nix
index 7b20083a80bf..8cca3b07ea4c 100644
--- a/pkgs/tools/text/textpieces/default.nix
+++ b/pkgs/tools/text/textpieces/default.nix
@@ -14,7 +14,7 @@
 , blueprint-compiler
 , gtksourceview5
 , gobject-introspection
-, wrapGAppsHook4
+, wrapGAppsHook
 , appstream-glib
 , desktop-file-utils
 }:
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     pythonEnv
     vala
     blueprint-compiler
-    wrapGAppsHook4
+    wrapGAppsHook
     appstream-glib
     desktop-file-utils
   ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e296abe63928..2e2097324da3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1198,8 +1198,6 @@ with pkgs;
     makeWrapper = makeBinaryWrapper;
   };
 
-  wrapGAppsHook4 = wrapGAppsHook.override { gtk3 = gtk4; };
-
   wrapGAppsNoGuiHook = wrapGAppsHook.override { isGraphical = false; };
 
   separateDebugInfo = makeSetupHook {
