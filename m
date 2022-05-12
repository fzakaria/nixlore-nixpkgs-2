From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/64] treewide: fix additional misspellings
Date: Thu, 12 May 2022 06:18:36 +0000
Message-ID: <172663.patch.428acab66e68@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/428acab66e68637b22ced9aa6284f594dea9a983
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md                  | 2 +-
 nixos/modules/services/backup/duplicati.nix                 | 2 +-
 .../services/continuous-integration/buildbot/master.nix     | 2 +-
 nixos/modules/services/continuous-integration/hail.nix      | 4 ++--
 pkgs/applications/audio/sonic-pi/default.nix                | 4 ++--
 pkgs/build-support/flutter/default.nix                      | 2 +-
 pkgs/development/haskell-modules/HACKING.md                 | 2 +-
 .../octave-modules/image-acquisition/default.nix            | 2 +-
 pkgs/development/python-modules/green/default.nix           | 2 +-
 pkgs/development/python-modules/pytest/default.nix          | 6 +++---
 pkgs/development/python2-modules/pytest/default.nix         | 6 +++---
 pkgs/games/0ad/game.nix                                     | 2 +-
 pkgs/games/colobot/default.nix                              | 2 +-
 pkgs/games/mnemosyne/default.nix                            | 2 +-
 pkgs/games/openra/engine.nix                                | 4 ++--
 pkgs/games/openra/mod.nix                                   | 2 +-
 pkgs/games/portmod/default.nix                              | 2 +-
 pkgs/misc/frescobaldi/default.nix                           | 6 +++---
 pkgs/misc/tmux-plugins/default.nix                          | 2 +-
 pkgs/os-specific/bsd/netbsd/default.nix                     | 2 +-
 pkgs/os-specific/darwin/maloader/default.nix                | 2 +-
 pkgs/shells/dgsh/default.nix                                | 2 +-
 pkgs/tools/X11/wpgtk/default.nix                            | 2 +-
 pkgs/tools/X11/xbrightness/default.nix                      | 2 +-
 pkgs/tools/admin/cjdns-tools/default.nix                    | 2 +-
 pkgs/tools/audio/acousticbrainz-client/default.nix          | 2 +-
 26 files changed, 35 insertions(+), 35 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index da757c7decac..4e46e08c8705 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -658,7 +658,7 @@ roughly translates to:
     python -c "import requests; import urllib"
   '';
 ```
-However, this is done in it's own phase, and not dependent on whether `doCheck = true;`
+However, this is done in its own phase, and not dependent on whether `doCheck = true;`
 
 This can also be useful in verifying that the package doesn't assume commonly
 present packages (e.g. `setuptools`)
diff --git a/nixos/modules/services/backup/duplicati.nix b/nixos/modules/services/backup/duplicati.nix
index 97864c44691b..28701452f43e 100644
--- a/nixos/modules/services/backup/duplicati.nix
+++ b/nixos/modules/services/backup/duplicati.nix
@@ -45,7 +45,7 @@ in
         default = "duplicati";
         type = types.str;
         description = ''
-          Duplicati runs as it's own user. It will only be able to backup world-readable files.
+          Duplicati runs as its own user. It will only be able to backup world-readable files.
           Run as root with special care.
         '';
       };
diff --git a/nixos/modules/services/continuous-integration/buildbot/master.nix b/nixos/modules/services/continuous-integration/buildbot/master.nix
index 80c6c6abfd0b..63635bdc35e8 100644
--- a/nixos/modules/services/continuous-integration/buildbot/master.nix
+++ b/nixos/modules/services/continuous-integration/buildbot/master.nix
@@ -1,4 +1,4 @@
-# NixOS module for Buildbot continous integration server.
+# NixOS module for Buildbot continuous integration server.
 
 { config, lib, options, pkgs, ... }:
 
diff --git a/nixos/modules/services/continuous-integration/hail.nix b/nixos/modules/services/continuous-integration/hail.nix
index 4070a3425c4f..f2be8ab8ae8c 100644
--- a/nixos/modules/services/continuous-integration/hail.nix
+++ b/nixos/modules/services/continuous-integration/hail.nix
@@ -15,8 +15,8 @@ in {
       default = false;
       description = ''
         Enables the Hail Auto Update Service. Hail can automatically deploy artifacts
-        built by a Hydra Continous Integration server. A common use case is to provide
-        continous deployment for single services or a full NixOS configuration.'';
+        built by a Hydra Continuous Integration server. A common use case is to provide
+        continuous deployment for single services or a full NixOS configuration.'';
     };
     profile = mkOption {
       type = types.str;
diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
index b41bea58453c..afc9c40f7015 100644
--- a/pkgs/applications/audio/sonic-pi/default.nix
+++ b/pkgs/applications/audio/sonic-pi/default.nix
@@ -31,8 +31,8 @@ let
     sha256 = "sha256-AE7iuSNnW1SAtBMplReGzXKcqD4GG23i10MIAWnlcPo=";
   };
 
-  # sonic pi uses it's own aubioonset with hardcoded parameters but will compile a whole aubio for it
-  # let's just build the aubioonset instead and link against aubio from nixpkgs
+  # sonic pi uses its own aubioonset with hardcoded parameters but will compile a whole aubio for it.
+  # Let's just build the aubioonset instead and link against aubio from nixpkgs.
   aubioonset = mkDerivation {
     name = "aubioonset";
     src = src;
diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index b678f94a4df8..062a2fcc6e9b 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -212,7 +212,7 @@ let
 
     # ensure we're using a lockfile for the right package version
     if [ -e pubspec.lock ]; then
-      # FIXME: currently this is broken. in theory this should not break, but flutter has it's own way of doing things.
+      # FIXME: currently this is broken. in theory this should not break, but flutter has its own way of doing things.
       # diff -u pubspec.lock $depsFolder/pubspec.lock
       true
     else
diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
index 8dc5c434672d..865de6dc68ca 100644
--- a/pkgs/development/haskell-modules/HACKING.md
+++ b/pkgs/development/haskell-modules/HACKING.md
@@ -137,7 +137,7 @@ following will happen:
     This is a list of Haskell packages that are known to be broken.
 
 -   [`hackage-packages.nix`](hackage-packages.nix) will be regenerated.  This
-    will mark all Haskell pacakges in `configuration-hackage2nix/broken.yaml`
+    will mark all Haskell packages in `configuration-hackage2nix/broken.yaml`
     as `broken`.
 
 -   The
diff --git a/pkgs/development/octave-modules/image-acquisition/default.nix b/pkgs/development/octave-modules/image-acquisition/default.nix
index 08c4305999b3..f5bedb52372f 100644
--- a/pkgs/development/octave-modules/image-acquisition/default.nix
+++ b/pkgs/development/octave-modules/image-acquisition/default.nix
@@ -25,7 +25,7 @@ buildOctavePackage rec {
     maintainers = with maintainers; [ KarlJoad ];
     description = "Functions to capture images from connected devices";
     longDescription = ''
-      The Octave-forge Image Aquisition package provides functions to
+      The Octave-forge Image Acquisition package provides functions to
       capture images from connected devices. Currently only v4l2 is supported.
     '';
   };
diff --git a/pkgs/development/python-modules/green/default.nix b/pkgs/development/python-modules/green/default.nix
index ccff2f21e1f9..52a5381430a8 100644
--- a/pkgs/development/python-modules/green/default.nix
+++ b/pkgs/development/python-modules/green/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage rec {
     lxml
   ];
 
-  # let green run it's own test suite
+  # let green run its own test suite
   checkPhase = ''
     $out/bin/green -tvvv \
       green.test.test_version \
diff --git a/pkgs/development/python-modules/pytest/default.nix b/pkgs/development/python-modules/pytest/default.nix
index 8c40c835feb0..928f3145dd08 100644
--- a/pkgs/development/python-modules/pytest/default.nix
+++ b/pkgs/development/python-modules/pytest/default.nix
@@ -75,9 +75,9 @@ buildPythonPackage rec {
     }
     preDistPhases+=" pytestcachePhase"
 
-    # pytest generates it's own bytecode files to improve assertion messages.
-    # These files similar to cpython's bytecode files but are never laoded
-    # by python interpreter directly. We remove them for a few reasons:
+    # pytest generates its own bytecode files to improve assertion messages.
+    # These files similar to cpython's bytecode files but are never loaded
+    # by the Python interpreter directly. We remove them for a few reasons:
     # - files are non-deterministic: https://github.com/NixOS/nixpkgs/issues/139292
     #   (file headers are generatedt by pytest directly and contain timestamps)
     # - files are not needed after tests are finished
diff --git a/pkgs/development/python2-modules/pytest/default.nix b/pkgs/development/python2-modules/pytest/default.nix
index 0a0ae571ba01..7ee2152b61fe 100644
--- a/pkgs/development/python2-modules/pytest/default.nix
+++ b/pkgs/development/python2-modules/pytest/default.nix
@@ -44,9 +44,9 @@ buildPythonPackage rec {
 
     preDistPhases+=" pytestcachePhase"
 
-    # pytest generates it's own bytecode files to improve assertion messages.
-    # These files similar to cpython's bytecode files but are never laoded
-    # by python interpreter directly. We remove them for a few reasons:
+    # pytest generates its own bytecode files to improve assertion messages.
+    # These files similar to cpython's bytecode files but are never loaded
+    # by the Python interpreter directly. We remove them for a few reasons:
     # - files are non-deterministic: https://github.com/NixOS/nixpkgs/issues/139292
     #   (file headers are generatedt by pytest directly and contain timestamps)
     # - files are not needed after tests are finished
diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
index 34a2cdddac82..491e7f1b8964 100644
--- a/pkgs/games/0ad/game.nix
+++ b/pkgs/games/0ad/game.nix
@@ -12,7 +12,7 @@
 let
   # the game requires a special version 78.6.0 of spidermonkey, otherwise
   # we get compilation errors. We override the src attribute of spidermonkey_78
-  # in order to reuse that declartion, while giving it a different source input.
+  # in order to reuse that declaration, while giving it a different source input.
   spidermonkey_78_6 = spidermonkey_78.overrideAttrs(old: rec {
     version = "78.6.0";
     src = fetchurl {
diff --git a/pkgs/games/colobot/default.nix b/pkgs/games/colobot/default.nix
index e1070843811c..f5db8cb7789e 100644
--- a/pkgs/games/colobot/default.nix
+++ b/pkgs/games/colobot/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = false;
 
-  # The binary ends in games directoy
+  # The build puts the binary in the games/ directory
   postInstall = ''
     mv $out/games $out/bin
     for contents in ${colobot-data}/share/games/colobot/*; do
diff --git a/pkgs/games/mnemosyne/default.nix b/pkgs/games/mnemosyne/default.nix
index 4a92b8c1014a..e52d2beec892 100644
--- a/pkgs/games/mnemosyne/default.nix
+++ b/pkgs/games/mnemosyne/default.nix
@@ -33,7 +33,7 @@ python.pkgs.buildPythonApplication rec {
     find . -type f -exec grep -H sys.exec_prefix {} ';' | cut -d: -f1 | xargs sed -i s,sys.exec_prefix,\"$out\",
   '';
 
-  # No tests/ directrory in tarball
+  # No tests/ directory in tarball
   doCheck = false;
 
   postInstall = ''
diff --git a/pkgs/games/openra/engine.nix b/pkgs/games/openra/engine.nix
index adc1bf76e005..8790b31a3d54 100644
--- a/pkgs/games/openra/engine.nix
+++ b/pkgs/games/openra/engine.nix
@@ -1,11 +1,11 @@
-/*  The package defintion for an OpenRA engine.
+/*  The package definition for an OpenRA engine.
     It shares code with `mod.nix` by what is defined in `common.nix`.
     Similar to `mod.nix` it is a generic package definition,
     in order to make it easy to define multiple variants of the OpenRA engine.
     For each mod provided by the engine, a wrapper script is created,
     matching the naming convention used by `mod.nix`.
     This package could be seen as providing a set of in-tree mods,
-    while the `mod.nix` pacakges provide a single out-of-tree mod.
+    while the `mod.nix` packages provide a single out-of-tree mod.
 */
 { lib, stdenv
 , packageAttrs
diff --git a/pkgs/games/openra/mod.nix b/pkgs/games/openra/mod.nix
index 4d0a18e6334e..275ac4070404 100644
--- a/pkgs/games/openra/mod.nix
+++ b/pkgs/games/openra/mod.nix
@@ -1,4 +1,4 @@
-/*  The package defintion for an OpenRA out-of-tree mod.
+/*  The package definition for an OpenRA out-of-tree mod.
     It shares code with `engine.nix` by what is defined in `common.nix`.
     To build an out-of-tree mod it needs the source code of the engine available,
     and they each need to be build with a specific version or fork of the engine,
diff --git a/pkgs/games/portmod/default.nix b/pkgs/games/portmod/default.nix
index 27e00a746486..f95181e06991 100644
--- a/pkgs/games/portmod/default.nix
+++ b/pkgs/games/portmod/default.nix
@@ -41,7 +41,7 @@ python3Packages.buildPythonApplication rec {
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
-  # build the rust library independantly
+  # build the rust library independently
   prePatch = ''
     substituteInPlace setup.py \
       --replace "from setuptools_rust import Binding, RustExtension" "" \
diff --git a/pkgs/misc/frescobaldi/default.nix b/pkgs/misc/frescobaldi/default.nix
index 03a402225f1b..5abcaa10fe2a 100644
--- a/pkgs/misc/frescobaldi/default.nix
+++ b/pkgs/misc/frescobaldi/default.nix
@@ -38,14 +38,14 @@ buildPythonApplication rec {
     description = "A LilyPond sheet music text editor";
     longDescription = ''
       Powerful text editor with syntax highlighting and automatic completion,
-      Music view with advanced Point & Click, Midi player to proof-listen
-      LilyPond-generated MIDI files, Midi capturing to enter music,
+      Music view with advanced Point & Click, MIDI player to proof-listen
+      LilyPond-generated MIDI files, MIDI capturing to enter music,
       Powerful Score Wizard to quickly setup a music score, Snippet Manager
       to store and apply text snippets, templates or scripts, Use multiple
       versions of LilyPond, automatically selects the correct version, Built-in
       LilyPond documentation browser and built-in User Guide, Smart
       layout-control functions like coloring specific objects in the PDF,
-      MusicXML import, Modern user iterface with configurable colors,
+      MusicXML import, Modern user interface with configurable colors,
       fonts and keyboard shortcuts
     '';
     license = licenses.gpl2Plus;
diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 7de74f405b41..594283679a24 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -101,7 +101,7 @@ in rec {
     };
     meta = {
       homepage = "https://github.com/tmux-plugins/tmux-continuum";
-      description = "continous saving of tmux environment";
+      description = "continuous saving of tmux environment";
       longDescription =
       ''
         Features:
diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index 25ac9ce451cc..06a32fdbb66c 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -657,7 +657,7 @@ in lib.makeScopeWithSplicing
   };
 
   # The full kernel. We do the funny thing of overridding the headers to the
-  # full kernal and not vice versa to avoid infinite recursion -- the headers
+  # full kernel and not vice versa to avoid infinite recursion -- the headers
   # come earlier in the bootstrap.
   sys = self.sys-headers.override {
     pname = "sys";
diff --git a/pkgs/os-specific/darwin/maloader/default.nix b/pkgs/os-specific/darwin/maloader/default.nix
index 1313c1897043..63ad11e74352 100644
--- a/pkgs/os-specific/darwin/maloader/default.nix
+++ b/pkgs/os-specific/darwin/maloader/default.nix
@@ -35,6 +35,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/shinh/maloader";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.linux;
-    broken = true; # 2018-09-08, no succesful build since 2017-08-21
+    broken = true; # 2018-09-08, no successful build since 2017-08-21
   };
 }
diff --git a/pkgs/shells/dgsh/default.nix b/pkgs/shells/dgsh/default.nix
index 2c98938b46d7..5683fe6ba058 100644
--- a/pkgs/shells/dgsh/default.nix
+++ b/pkgs/shells/dgsh/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
     find . -name \*.diff | xargs rm -f
     rm -rf unix-tools/*/gnulib
     patchShebangs unix-tools/diffutils/man/help2man
-    export RSYNC=true # set to rsync binary, eventhough it is not used.
+    export RSYNC=true # set to rsync binary, even though it is not used.
     make PREFIX=$out config
   '';
 
diff --git a/pkgs/tools/X11/wpgtk/default.nix b/pkgs/tools/X11/wpgtk/default.nix
index 48b3bbffd324..2fedabceca38 100644
--- a/pkgs/tools/X11/wpgtk/default.nix
+++ b/pkgs/tools/X11/wpgtk/default.nix
@@ -39,7 +39,7 @@ python3Packages.buildPythonApplication rec {
     longDescription = ''
      In short, wpgtk is a colorscheme/wallpaper manager with a template system attached which lets you create templates from any textfile and will replace keywords on it on the fly, allowing for great styling and theming possibilities.
 
-     wpgtk uses pywal as its colorscheme generator, but builds upon it with a UI and other features, such as the abilty to mix and edit the colorschemes generated and save them with their respective wallpapers, having light and dark themes, hackable and fast GTK theme made specifically for wpgtk and custom keywords and values to replace in templates.
+     wpgtk uses pywal as its colorscheme generator, but builds upon it with a UI and other features, such as the ability to mix and edit the colorschemes generated and save them with their respective wallpapers, having light and dark themes, hackable and fast GTK theme made specifically for wpgtk and custom keywords and values to replace in templates.
 
      INFO: To work properly, this tool needs "programs.dconf.enable = true" on nixos or dconf installed. A reboot may be required after installing dconf.
      '';
diff --git a/pkgs/tools/X11/xbrightness/default.nix b/pkgs/tools/X11/xbrightness/default.nix
index 1445c60ccb19..be8c9e293a8d 100644
--- a/pkgs/tools/X11/xbrightness/default.nix
+++ b/pkgs/tools/X11/xbrightness/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   installTargets = [ "install" "install.man" ];
 
   meta = {
-    description = "X11 brigthness and gamma software control";
+    description = "X11 brightness and gamma software control";
     homepage = "http://shallowsky.com/software";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
diff --git a/pkgs/tools/admin/cjdns-tools/default.nix b/pkgs/tools/admin/cjdns-tools/default.nix
index 2468d329548c..35c57721cbc4 100644
--- a/pkgs/tools/admin/cjdns-tools/default.nix
+++ b/pkgs/tools/admin/cjdns-tools/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation {
 
   meta = with lib; {
     homepage = "https://github.com/cjdelisle/cjdns";
-    description = "Tools for cjdns managment";
+    description = "Tools for cjdns management";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ mkg20001 ];
     platforms = platforms.linux;
diff --git a/pkgs/tools/audio/acousticbrainz-client/default.nix b/pkgs/tools/audio/acousticbrainz-client/default.nix
index 651605679684..1bfc65f5e228 100644
--- a/pkgs/tools/audio/acousticbrainz-client/default.nix
+++ b/pkgs/tools/audio/acousticbrainz-client/default.nix
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication rec {
   propagatedBuildInputs = [ essentia-extractor python3Packages.requests ];
 
   postPatch = ''
-    # The installer needs the streaming_extractor_music binary in the source directoy,
+    # The installer needs the streaming_extractor_music binary in the source directory,
     # so we provide a symlink to it.
     ln -s ${essentia-extractor}/bin/streaming_extractor_music streaming_extractor_music
   '';
