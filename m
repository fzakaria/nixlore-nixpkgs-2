From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/64] treewide: fix additional misspellings
Date: Thu, 12 May 2022 06:18:32 +0000
Message-ID: <172663.patch.5c542e4cf7b1@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/5c542e4cf7b1c721eb23d53ae933f263411f2690
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md                  | 2 +-
 nixos/modules/services/security/usbguard.nix                | 4 ++--
 pkgs/applications/audio/furnace/default.nix                 | 6 +++---
 pkgs/applications/blockchains/sumokoin/default.nix          | 2 +-
 pkgs/applications/editors/neovim/utils.nix                  | 4 ++--
 pkgs/applications/misc/udiskie/default.nix                  | 2 +-
 pkgs/applications/misc/usb-reset/default.nix                | 2 +-
 pkgs/applications/networking/nload/default.nix              | 2 +-
 pkgs/applications/networking/tsung/default.nix              | 2 +-
 pkgs/build-support/bintools-wrapper/ld-wrapper.sh           | 2 +-
 pkgs/build-support/cc-wrapper/cc-wrapper.sh                 | 2 +-
 pkgs/build-support/cc-wrapper/gnat-wrapper.sh               | 2 +-
 pkgs/build-support/dotnet/build-dotnet-module/default.nix   | 2 +-
 .../build-support/references-by-popularity/closure-graph.py | 2 +-
 pkgs/build-support/setup-hooks/role.bash                    | 2 +-
 pkgs/build-support/substitute/substitute-all.nix            | 2 +-
 pkgs/data/fonts/d2coding/default.nix                        | 4 ++--
 pkgs/data/fonts/profont/default.nix                         | 2 +-
 pkgs/data/fonts/tewi/default.nix                            | 2 +-
 pkgs/development/compilers/dmd/default.nix                  | 2 +-
 pkgs/development/compilers/elm/default.nix                  | 2 +-
 pkgs/development/compilers/factor-lang/factor98.nix         | 2 +-
 pkgs/development/compilers/gcc/common/configure-flags.nix   | 2 +-
 pkgs/development/compilers/llvm/10/compiler-rt/default.nix  | 2 +-
 pkgs/development/compilers/llvm/10/default.nix              | 2 +-
 pkgs/development/compilers/llvm/11/compiler-rt/default.nix  | 2 +-
 pkgs/development/compilers/llvm/11/default.nix              | 2 +-
 pkgs/development/compilers/llvm/12/compiler-rt/default.nix  | 2 +-
 pkgs/development/compilers/llvm/12/default.nix              | 2 +-
 pkgs/development/compilers/llvm/13/compiler-rt/default.nix  | 2 +-
 pkgs/development/compilers/llvm/13/default.nix              | 2 +-
 pkgs/development/compilers/llvm/14/compiler-rt/default.nix  | 2 +-
 pkgs/development/compilers/llvm/14/default.nix              | 2 +-
 pkgs/development/compilers/llvm/5/compiler-rt/default.nix   | 2 +-
 pkgs/development/compilers/llvm/6/compiler-rt/default.nix   | 2 +-
 pkgs/development/compilers/llvm/7/compiler-rt/default.nix   | 2 +-
 pkgs/development/compilers/llvm/7/default.nix               | 2 +-
 pkgs/development/compilers/llvm/8/compiler-rt/default.nix   | 2 +-
 pkgs/development/compilers/llvm/8/default.nix               | 2 +-
 pkgs/development/compilers/llvm/9/compiler-rt/default.nix   | 2 +-
 pkgs/development/compilers/llvm/9/default.nix               | 2 +-
 pkgs/development/compilers/llvm/git/compiler-rt/default.nix | 2 +-
 pkgs/development/compilers/llvm/git/default.nix             | 2 +-
 .../development/compilers/llvm/rocm/compiler-rt/default.nix | 2 +-
 pkgs/development/haskell-modules/configuration-common.nix   | 6 +++---
 pkgs/development/interpreters/clisp/default.nix             | 2 +-
 pkgs/development/interpreters/clisp/hg.nix                  | 2 +-
 pkgs/development/interpreters/racket/default.nix            | 2 +-
 pkgs/development/libraries/java/jffi/default.nix            | 4 ++--
 pkgs/development/libraries/kerberos/heimdal.nix             | 2 +-
 pkgs/development/libraries/zlib/default.nix                 | 2 +-
 pkgs/development/python-modules/hg-commitsigs/default.nix   | 2 +-
 pkgs/development/python-modules/pdfminer_six/default.nix    | 2 +-
 pkgs/development/python-modules/pyasn/default.nix           | 2 +-
 pkgs/development/python-modules/thinc/default.nix           | 2 +-
 .../tools/poetry2nix/poetry2nix/pkgs/poetry/default.nix     | 2 +-
 pkgs/tools/bluetooth/bluez-alsa/default.nix                 | 2 +-
 57 files changed, 65 insertions(+), 65 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 4357d25574cc..da757c7decac 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1638,7 +1638,7 @@ no maintainer, so maintenance falls back to the package set maintainers.
 
 ### Updating packages in bulk
 
-There is a tool to update alot of python libraries in bulk, it exists at
+There is a tool to update a lot of Python libraries in bulk, it exists at
 `maintainers/scripts/update-python-libraries` with this repository.
 
 It can quickly update minor or major versions for all packages selected
diff --git a/nixos/modules/services/security/usbguard.nix b/nixos/modules/services/security/usbguard.nix
index 201b37f17ba5..a7a4219596d6 100644
--- a/nixos/modules/services/security/usbguard.nix
+++ b/nixos/modules/services/security/usbguard.nix
@@ -118,9 +118,9 @@ in
         type = types.bool;
         default = false;
         description = ''
-          The  USBGuard  daemon  modifies  some attributes of controller
+          The USBGuard daemon modifies some attributes of controller
           devices like the default authorization state of new child device
-          instances. Using this setting, you can controll whether the daemon
+          instances. Using this setting, you can control whether the daemon
           will try to restore the attribute values to the state before
           modificaton on shutdown.
         '';
diff --git a/pkgs/applications/audio/furnace/default.nix b/pkgs/applications/audio/furnace/default.nix
index 115c5b7767d2..9d2d5d24389b 100644
--- a/pkgs/applications/audio/furnace/default.nix
+++ b/pkgs/applications/audio/furnace/default.nix
@@ -63,9 +63,9 @@ stdenv.mkDerivation rec {
   ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # Normal CMake install phase on Darwin only installs the binary, the user is expected to use CPack to build a
-    # bundle. That adds alot of overhead for not much benefit (CPack is currently abit broken, and needs impure access
-    # to /usr/bin/hdiutil). So we'll manually assemble & install everything instead.
+    # The normal CMake install phase on Darwin only installs the binary, the user is expected to use CPack to build a
+    # bundle. That adds a lot of overhead for not much benefit (CPack is currently a bit broken, and needs impure access
+    # to /usr/bin/hdiutil). So we manually assemble and install everything instead.
 
     mkdir -p $out/{Applications/Furnace.app/Contents/{MacOS,Resources},share/{,doc,licenses}/furnace}
     mv $out/{bin,Applications/Furnace.app/Contents/MacOS}/furnace
diff --git a/pkgs/applications/blockchains/sumokoin/default.nix b/pkgs/applications/blockchains/sumokoin/default.nix
index ee817b581953..fa08e0de7c69 100644
--- a/pkgs/applications/blockchains/sumokoin/default.nix
+++ b/pkgs/applications/blockchains/sumokoin/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
-    description = "A fork of Monero and a truely fungible cryptocurrency";
+    description = "A fork of Monero and a truly fungible cryptocurrency";
     homepage = "https://www.sumokoin.org/";
     license = licenses.bsd3;
     maintainers = with maintainers; [ fpletz ];
diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index 543757c0510e..ca74abd7c5bc 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -16,8 +16,8 @@ let
   # arguments (["-u" writeText "init.vim" GENERATEDRC)]).
   # This makes it possible to write the config anywhere: on a per-project basis
   # .nvimrc or in $XDG_CONFIG_HOME/nvim/init.vim to avoid sideeffects.
-  # Indeed, note that wrapping with `-u init.vim` has sideeffects like .nvimrc wont be loaded
-  # anymore, $MYVIMRC wont be set etc
+  # Indeed, note that wrapping with `-u init.vim` has sideeffects like .nvimrc won't be loaded
+  # anymore, $MYVIMRC won't be set etc
   makeNeovimConfig =
     {
     withPython2 ? false
diff --git a/pkgs/applications/misc/udiskie/default.nix b/pkgs/applications/misc/udiskie/default.nix
index d5d4b766e775..94f52f82e6c2 100644
--- a/pkgs/applications/misc/udiskie/default.nix
+++ b/pkgs/applications/misc/udiskie/default.nix
@@ -79,7 +79,7 @@ python3.pkgs.buildPythonApplication rec {
     changelog = "https://github.com/coldfix/udiskie/blob/${src.rev}/CHANGES.rst";
     description = "Removable disk automounter for udisks";
     longDescription = ''
-      udiskie is a udisks2 front-end that allows to manage removeable media such
+      udiskie is a udisks2 front-end that allows managing removable media such
       as CDs or flash drives from userspace.
 
       Its features include:
diff --git a/pkgs/applications/misc/usb-reset/default.nix b/pkgs/applications/misc/usb-reset/default.nix
index db05eda0d41d..280c9a5dae7b 100644
--- a/pkgs/applications/misc/usb-reset/default.nix
+++ b/pkgs/applications/misc/usb-reset/default.nix
@@ -7,7 +7,7 @@
 stdenv.mkDerivation rec {
   pname = "usb-reset";
   # not tagged, but changelog has this with the date of the e9a9d6c commit
-  # and no significant change occured between bumping the version in the Makefile and that
+  # and no significant change occurred between bumping the version in the Makefile and that
   # and the changes since then (up to ff822d8) seem snap related
   version = "0.3";
 
diff --git a/pkgs/applications/networking/nload/default.nix b/pkgs/applications/networking/nload/default.nix
index 8b97bbf4635a..feffde4acc95 100644
--- a/pkgs/applications/networking/nload/default.nix
+++ b/pkgs/applications/networking/nload/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
       nload is a console application which monitors network traffic and
       bandwidth usage in real time. It visualizes the in- and outgoing traffic
       using two graphs and provides additional info like total amount of
-      transfered data and min/max network usage.
+      transferred data and min/max network usage.
     '';
     homepage = "http://www.roland-riegel.de/nload/index.html";
     license = lib.licenses.gpl2;
diff --git a/pkgs/applications/networking/tsung/default.nix b/pkgs/applications/networking/tsung/default.nix
index a811d7c73eda..6502b4d7c3cf 100644
--- a/pkgs/applications/networking/tsung/default.nix
+++ b/pkgs/applications/networking/tsung/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     # Make tsung_stats.pl accessible
-    # Leaving .pl at the end since all of tsung documentation is refering to it
+    # Leaving .pl at the end since all of the tsung documentation refers to it
     # as tsung_stats.pl
     ln -s $out/lib/tsung/bin/tsung_stats.pl $out/bin/tsung_stats.pl
 
diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
index fb01c5096d5b..ade023432df3 100644
--- a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
@@ -21,7 +21,7 @@ if [ -z "${NIX_BINTOOLS_WRAPPER_FLAGS_SET_@suffixSalt@:-}" ]; then
 fi
 
 
-# Optionally filter out paths not refering to the store.
+# Optionally filter out paths not referring to the store.
 expandResponseParams "$@"
 
 # NIX_LINK_TYPE is set if ld has been called through our cc wrapper. We take
diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index 1220841162c3..369d0515a871 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -79,7 +79,7 @@ if [ "$nonFlagArgs" = 0 ]; then
     dontLink=1
 fi
 
-# Optionally filter out paths not refering to the store.
+# Optionally filter out paths not referring to the store.
 if [[ "${NIX_ENFORCE_PURITY:-}" = 1 && -n "$NIX_STORE" ]]; then
     rest=()
     nParams=${#params[@]}
diff --git a/pkgs/build-support/cc-wrapper/gnat-wrapper.sh b/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
index 5714b228c595..f5579521fd3c 100644
--- a/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
@@ -73,7 +73,7 @@ if [ "$nonFlagArgs" = 0 ]; then
     dontLink=1
 fi
 
-# Optionally filter out paths not refering to the store.
+# Optionally filter out paths not referring to the store.
 if [[ "${NIX_ENFORCE_PURITY:-}" = 1 && -n "$NIX_STORE" ]]; then
     rest=()
     nParams=${#params[@]}
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index de196c75e729..f51b92b1e34e 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -66,7 +66,7 @@
 assert projectFile == null -> throw "Defining the `projectFile` attribute is required. This is usually an `.csproj`, or `.sln` file.";
 
 # TODO: Automatically generate a dependency file when a lockfile is present.
-# This file is unfortunately almost never present, as Microsoft recommands not to push this in upstream repositories.
+# This file is unfortunately almost never present, as Microsoft recommends not to push this in upstream repositories.
 assert nugetDeps == null -> throw "Defining the `nugetDeps` attribute is required, as to lock the NuGet dependencies. This file can be generated by running the `passthru.fetch-deps` script.";
 
 let
diff --git a/pkgs/build-support/references-by-popularity/closure-graph.py b/pkgs/build-support/references-by-popularity/closure-graph.py
index 579f3b041fa8..d6b90313b697 100644
--- a/pkgs/build-support/references-by-popularity/closure-graph.py
+++ b/pkgs/build-support/references-by-popularity/closure-graph.py
@@ -18,7 +18,7 @@
 # own level of binary diffing.
 #
 # For an example, Docker Images. If each store path is a separate layer
-# then Docker Images can be very efficiently transfered between systems,
+# then Docker Images can be very efficiently transferred between systems,
 # and we get very good cache reuse between images built with the same
 # version of Nixpkgs. However, since Docker only reliably supports a
 # small number of layers (42) it is important to pick the individual
diff --git a/pkgs/build-support/setup-hooks/role.bash b/pkgs/build-support/setup-hooks/role.bash
index b2d34a1f8606..754c95aed3f6 100644
--- a/pkgs/build-support/setup-hooks/role.bash
+++ b/pkgs/build-support/setup-hooks/role.bash
@@ -49,7 +49,7 @@ function getTargetRoleEnvHook() {
     getRole "$depTargetOffset"
 }
 
-# This variant is inteneded specifically for code-prodocing tool wrapper scripts
+# This variant is intended specifically for code-prodocing tool wrapper scripts
 # `NIX_@wrapperName@_TARGET_*_@suffixSalt@` tracks this (needs to be an exported
 # env var so can't use fancier data structures).
 function getTargetRoleWrapper() {
diff --git a/pkgs/build-support/substitute/substitute-all.nix b/pkgs/build-support/substitute/substitute-all.nix
index 57b160bbe901..f49d56041f7e 100644
--- a/pkgs/build-support/substitute/substitute-all.nix
+++ b/pkgs/build-support/substitute/substitute-all.nix
@@ -2,7 +2,7 @@
 
 args:
 
-# see the substituteAll in the nixpkgs documentation for usage and constaints
+# see the substituteAll in the nixpkgs documentation for usage and constraints
 stdenvNoCC.mkDerivation ({
   name = if args ? name then args.name else baseNameOf (toString args.src);
   builder = ./substitute-all.sh;
diff --git a/pkgs/data/fonts/d2coding/default.nix b/pkgs/data/fonts/d2coding/default.nix
index 25d92fc0f9ee..7ced860b0da5 100644
--- a/pkgs/data/fonts/d2coding/default.nix
+++ b/pkgs/data/fonts/d2coding/default.nix
@@ -19,9 +19,9 @@ in fetchzip {
     description = "Monospace font with support for Korean and latin characters";
     longDescription = ''
       D2Coding is a monospace font developed by a Korean IT Company called Naver.
-      Font is good for displaying both Korean characters and latin characters,
+      The font is good for displaying both Korean and Latin characters,
       as sometimes these two languages could share some similar strokes.
-      Since verion 1.3, D2Coding font is officially supported by the font
+      Since version 1.3, D2Coding font is officially supported by the font
       creator, with symbols for Powerline.
     '';
     homepage = "https://github.com/naver/d2codingfont";
diff --git a/pkgs/data/fonts/profont/default.nix b/pkgs/data/fonts/profont/default.nix
index 3570bf7bf91a..59b06e324af9 100644
--- a/pkgs/data/fonts/profont/default.nix
+++ b/pkgs/data/fonts/profont/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation {
   version = "2019-11";
 
   # Note: stripRoot doesn't work because the archive
-  # constains the metadata directory `__MACOSX`.
+  # contains the metadata directory `__MACOSX`.
   src = fetchzip {
     url = "https://tobiasjung.name/downloadfile.php?file=profont-x11.zip";
     sha256 = "12dbm87wvcpmn7nzgzwlk45cybp091diara8blqm6129ps27z6kb";
diff --git a/pkgs/data/fonts/tewi/default.nix b/pkgs/data/fonts/tewi/default.nix
index 1cf31b5affe7..f56b8cef5107 100644
--- a/pkgs/data/fonts/tewi/default.nix
+++ b/pkgs/data/fonts/tewi/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     description = "A nice bitmap font, readable even at small sizes";
     longDescription = ''
       Tewi is a bitmap font, readable even at very small font sizes. This is
-      particularily useful while programming, to fit a lot of code on your
+      particularly useful while programming, to fit a lot of code on your
       screen.
     '';
     homepage = "https://github.com/lucy/tewi-font";
diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
index 04dbfc0faa9e..8871758b966b 100644
--- a/pkgs/development/compilers/dmd/default.nix
+++ b/pkgs/development/compilers/dmd/default.nix
@@ -122,7 +122,7 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  # many tests are disbled because they are failing
+  # many tests are disabled because they are failing
 
   # NOTE: Purity check is disabled for checkPhase because it doesn't fare well
   # with the DMD linker. See https://github.com/NixOS/nixpkgs/issues/97420
diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
index 4dcdfb189d6a..dbfe926542ec 100644
--- a/pkgs/development/compilers/elm/default.nix
+++ b/pkgs/development/compilers/elm/default.nix
@@ -2,7 +2,7 @@
 
 let
 
-  # To controll nodejs version we pass down
+  # To control nodejs version we pass down
   nodejs = pkgs.nodejs-14_x;
 
   fetchElmDeps = pkgs.callPackage ./fetchElmDeps.nix { };
diff --git a/pkgs/development/compilers/factor-lang/factor98.nix b/pkgs/development/compilers/factor-lang/factor98.nix
index f9b593398259..a4b342107faf 100644
--- a/pkgs/development/compilers/factor-lang/factor98.nix
+++ b/pkgs/development/compilers/factor-lang/factor98.nix
@@ -156,7 +156,7 @@ stdenv.mkDerivation {
 
   # For now, the check phase runs, but should always return 0. This way the logs
   # contain the test failures until all unit tests are fixed. Then, it should
-  # return 1 if any test failures have occured.
+  # return 1 if any test failures have occurred.
   doCheck = false;
   checkPhase = ''
     runHook preCheck
diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
index bebf91114d70..5db0840be01e 100644
--- a/pkgs/development/compilers/gcc/common/configure-flags.nix
+++ b/pkgs/development/compilers/gcc/common/configure-flags.nix
@@ -29,7 +29,7 @@ assert langJava -> lib.versionOlder version "7";
 
 # Note [Windows Exception Handling]
 # sjlj (short jump long jump) exception handling makes no sense on x86_64,
-# it's forcably slowing programs down as it produces a constant overhead.
+# it's forcibly slowing programs down as it produces a constant overhead.
 # On x86_64 we have SEH (Structured Exception Handling) and we should use
 # that. On i686, we do not have SEH, and have to use sjlj with dwarf2.
 # Hence it's now conditional on x86_32 (i686 is 32bit).
diff --git a/pkgs/development/compilers/llvm/10/compiler-rt/default.nix b/pkgs/development/compilers/llvm/10/compiler-rt/default.nix
index d74aa519b769..36594af72bd9 100644
--- a/pkgs/development/compilers/llvm/10/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/10/compiler-rt/default.nix
@@ -80,7 +80,7 @@ stdenv.mkDerivation {
       --replace "#include <assert.h>" ""
   '';
 
-  # Hack around weird upsream RPATH bug
+  # Hack around weird upstream RPATH bug
   postInstall = lib.optionalString (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isWasm) ''
     ln -s "$out/lib"/*/* "$out/lib"
   '' + lib.optionalString (useLLVM) ''
diff --git a/pkgs/development/compilers/llvm/10/default.nix b/pkgs/development/compilers/llvm/10/default.nix
index 5cb6c278659d..035b10928e9c 100644
--- a/pkgs/development/compilers/llvm/10/default.nix
+++ b/pkgs/development/compilers/llvm/10/default.nix
@@ -4,7 +4,7 @@
 , buildLlvmTools # tools, but from the previous stage, for cross
 , targetLlvmLibraries # libraries, but from the next stage, for cross
 # This is the default binutils, but with *this* version of LLD rather
-# than the default LLVM verion's, if LLD is the choice. We use these for
+# than the default LLVM version's, if LLD is the choice. We use these for
 # the `useLLVM` bootstrapping below.
 , bootBintoolsNoLibc ?
     if stdenv.targetPlatform.linker == "lld"
diff --git a/pkgs/development/compilers/llvm/11/compiler-rt/default.nix b/pkgs/development/compilers/llvm/11/compiler-rt/default.nix
index 4968c8bcfbd8..bddb29d310bd 100644
--- a/pkgs/development/compilers/llvm/11/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/11/compiler-rt/default.nix
@@ -88,7 +88,7 @@ stdenv.mkDerivation {
       --replace "#include <assert.h>" ""
   '';
 
-  # Hack around weird upsream RPATH bug
+  # Hack around weird upstream RPATH bug
   postInstall = lib.optionalString (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isWasm) ''
     ln -s "$out/lib"/*/* "$out/lib"
   '' + lib.optionalString (useLLVM) ''
diff --git a/pkgs/development/compilers/llvm/11/default.nix b/pkgs/development/compilers/llvm/11/default.nix
index 82a78af85cac..cb01df497e69 100644
--- a/pkgs/development/compilers/llvm/11/default.nix
+++ b/pkgs/development/compilers/llvm/11/default.nix
@@ -4,7 +4,7 @@
 , buildLlvmTools # tools, but from the previous stage, for cross
 , targetLlvmLibraries # libraries, but from the next stage, for cross
 # This is the default binutils, but with *this* version of LLD rather
-# than the default LLVM verion's, if LLD is the choice. We use these for
+# than the default LLVM version's, if LLD is the choice. We use these for
 # the `useLLVM` bootstrapping below.
 , bootBintoolsNoLibc ?
     if stdenv.targetPlatform.linker == "lld"
diff --git a/pkgs/development/compilers/llvm/12/compiler-rt/default.nix b/pkgs/development/compilers/llvm/12/compiler-rt/default.nix
index 4b2907ed3078..1ca59775eabc 100644
--- a/pkgs/development/compilers/llvm/12/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/12/compiler-rt/default.nix
@@ -83,7 +83,7 @@ stdenv.mkDerivation {
       --replace "#include <assert.h>" ""
   '';
 
-  # Hack around weird upsream RPATH bug
+  # Hack around weird upstream RPATH bug
   postInstall = lib.optionalString (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isWasm) ''
     ln -s "$out/lib"/*/* "$out/lib"
   '' + lib.optionalString (useLLVM) ''
diff --git a/pkgs/development/compilers/llvm/12/default.nix b/pkgs/development/compilers/llvm/12/default.nix
index 4a2a7ee87894..0808fd541f4a 100644
--- a/pkgs/development/compilers/llvm/12/default.nix
+++ b/pkgs/development/compilers/llvm/12/default.nix
@@ -4,7 +4,7 @@
 , buildLlvmTools # tools, but from the previous stage, for cross
 , targetLlvmLibraries # libraries, but from the next stage, for cross
 # This is the default binutils, but with *this* version of LLD rather
-# than the default LLVM verion's, if LLD is the choice. We use these for
+# than the default LLVM version's, if LLD is the choice. We use these for
 # the `useLLVM` bootstrapping below.
 , bootBintoolsNoLibc ?
     if stdenv.targetPlatform.linker == "lld"
diff --git a/pkgs/development/compilers/llvm/13/compiler-rt/default.nix b/pkgs/development/compilers/llvm/13/compiler-rt/default.nix
index 10b89b91b96f..1ef31169e711 100644
--- a/pkgs/development/compilers/llvm/13/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/13/compiler-rt/default.nix
@@ -88,7 +88,7 @@ stdenv.mkDerivation {
       --replace "#include <assert.h>" ""
   '';
 
-  # Hack around weird upsream RPATH bug
+  # Hack around weird upstream RPATH bug
   postInstall = lib.optionalString (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isWasm) ''
     ln -s "$out/lib"/*/* "$out/lib"
   '' + lib.optionalString (useLLVM) ''
diff --git a/pkgs/development/compilers/llvm/13/default.nix b/pkgs/development/compilers/llvm/13/default.nix
index 874be111ade0..385575aebff4 100644
--- a/pkgs/development/compilers/llvm/13/default.nix
+++ b/pkgs/development/compilers/llvm/13/default.nix
@@ -4,7 +4,7 @@
 , buildLlvmTools # tools, but from the previous stage, for cross
 , targetLlvmLibraries # libraries, but from the next stage, for cross
 # This is the default binutils, but with *this* version of LLD rather
-# than the default LLVM verion's, if LLD is the choice. We use these for
+# than the default LLVM version's, if LLD is the choice. We use these for
 # the `useLLVM` bootstrapping below.
 , bootBintoolsNoLibc ?
     if stdenv.targetPlatform.linker == "lld"
diff --git a/pkgs/development/compilers/llvm/14/compiler-rt/default.nix b/pkgs/development/compilers/llvm/14/compiler-rt/default.nix
index 59ca5348fed4..3fcf1b7fea08 100644
--- a/pkgs/development/compilers/llvm/14/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/14/compiler-rt/default.nix
@@ -98,7 +98,7 @@ stdenv.mkDerivation {
       --replace "#include <assert.h>" ""
   '';
 
-  # Hack around weird upsream RPATH bug
+  # Hack around weird upstream RPATH bug
   postInstall = lib.optionalString (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isWasm) ''
     ln -s "$out/lib"/*/* "$out/lib"
   '' + lib.optionalString (useLLVM) ''
diff --git a/pkgs/development/compilers/llvm/14/default.nix b/pkgs/development/compilers/llvm/14/default.nix
index 4e5e85684a2a..83d7433ac357 100644
--- a/pkgs/development/compilers/llvm/14/default.nix
+++ b/pkgs/development/compilers/llvm/14/default.nix
@@ -4,7 +4,7 @@
 , buildLlvmTools # tools, but from the previous stage, for cross
 , targetLlvmLibraries # libraries, but from the next stage, for cross
 # This is the default binutils, but with *this* version of LLD rather
-# than the default LLVM verion's, if LLD is the choice. We use these for
+# than the default LLVM version's, if LLD is the choice. We use these for
 # the `useLLVM` bootstrapping below.
 , bootBintoolsNoLibc ?
     if stdenv.targetPlatform.linker == "lld"
diff --git a/pkgs/development/compilers/llvm/5/compiler-rt/default.nix b/pkgs/development/compilers/llvm/5/compiler-rt/default.nix
index f6f59bb6d99b..4a1dccf32c9f 100644
--- a/pkgs/development/compilers/llvm/5/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/5/compiler-rt/default.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation {
       --replace "#include <assert.h>" ""
   '';
 
-  # Hack around weird upsream RPATH bug
+  # Hack around weird upstream RPATH bug
   postInstall = lib.optionalString (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isWasm) ''
     ln -s "$out/lib"/*/* "$out/lib"
   '' + lib.optionalString (useLLVM) ''
diff --git a/pkgs/development/compilers/llvm/6/compiler-rt/default.nix b/pkgs/development/compilers/llvm/6/compiler-rt/default.nix
index 41442a2f1838..a7e6d0ef1f01 100644
--- a/pkgs/development/compilers/llvm/6/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/6/compiler-rt/default.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation {
       --replace "#include <assert.h>" ""
   '';
 
-  # Hack around weird upsream RPATH bug
+  # Hack around weird upstream RPATH bug
   postInstall = lib.optionalString (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isWasm) ''
     ln -s "$out/lib"/*/* "$out/lib"
   '' + lib.optionalString (useLLVM) ''
diff --git a/pkgs/development/compilers/llvm/7/compiler-rt/default.nix b/pkgs/development/compilers/llvm/7/compiler-rt/default.nix
index 4937577c7b1b..8ba54f934134 100644
--- a/pkgs/development/compilers/llvm/7/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/7/compiler-rt/default.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation {
       --replace "#include <assert.h>" ""
   '';
 
-  # Hack around weird upsream RPATH bug
+  # Hack around weird upstream RPATH bug
   postInstall = lib.optionalString (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isWasm) ''
     ln -s "$out/lib"/*/* "$out/lib"
   '' + lib.optionalString (useLLVM) ''
diff --git a/pkgs/development/compilers/llvm/7/default.nix b/pkgs/development/compilers/llvm/7/default.nix
index f0908f30775d..94557c1325b4 100644
--- a/pkgs/development/compilers/llvm/7/default.nix
+++ b/pkgs/development/compilers/llvm/7/default.nix
@@ -4,7 +4,7 @@
 , buildLlvmTools # tools, but from the previous stage, for cross
 , targetLlvmLibraries # libraries, but from the next stage, for cross
 # This is the default binutils, but with *this* version of LLD rather
-# than the default LLVM verion's, if LLD is the choice. We use these for
+# than the default LLVM version's, if LLD is the choice. We use these for
 # the `useLLVM` bootstrapping below.
 , bootBintoolsNoLibc ?
     if stdenv.targetPlatform.linker == "lld"
diff --git a/pkgs/development/compilers/llvm/8/compiler-rt/default.nix b/pkgs/development/compilers/llvm/8/compiler-rt/default.nix
index 9ff81a32dbc6..778508dbcfaa 100644
--- a/pkgs/development/compilers/llvm/8/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/8/compiler-rt/default.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation {
       --replace "#include <assert.h>" ""
   '';
 
-  # Hack around weird upsream RPATH bug
+  # Hack around weird upstream RPATH bug
   postInstall = lib.optionalString (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isWasm) ''
     ln -s "$out/lib"/*/* "$out/lib"
   '' + lib.optionalString (useLLVM) ''
diff --git a/pkgs/development/compilers/llvm/8/default.nix b/pkgs/development/compilers/llvm/8/default.nix
index 43050a72b922..522222c35fae 100644
--- a/pkgs/development/compilers/llvm/8/default.nix
+++ b/pkgs/development/compilers/llvm/8/default.nix
@@ -4,7 +4,7 @@
 , buildLlvmTools # tools, but from the previous stage, for cross
 , targetLlvmLibraries # libraries, but from the next stage, for cross
 # This is the default binutils, but with *this* version of LLD rather
-# than the default LLVM verion's, if LLD is the choice. We use these for
+# than the default LLVM version's, if LLD is the choice. We use these for
 # the `useLLVM` bootstrapping below.
 , bootBintoolsNoLibc ?
     if stdenv.targetPlatform.linker == "lld"
diff --git a/pkgs/development/compilers/llvm/9/compiler-rt/default.nix b/pkgs/development/compilers/llvm/9/compiler-rt/default.nix
index 7e13b7f6216c..3a2a2da0c2a4 100644
--- a/pkgs/development/compilers/llvm/9/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/9/compiler-rt/default.nix
@@ -80,7 +80,7 @@ stdenv.mkDerivation {
       --replace "#include <assert.h>" ""
   '';
 
-  # Hack around weird upsream RPATH bug
+  # Hack around weird upstream RPATH bug
   postInstall = lib.optionalString (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isWasm) ''
     ln -s "$out/lib"/*/* "$out/lib"
   '' + lib.optionalString (useLLVM) ''
diff --git a/pkgs/development/compilers/llvm/9/default.nix b/pkgs/development/compilers/llvm/9/default.nix
index 7efe8486a387..072ed8af9ef1 100644
--- a/pkgs/development/compilers/llvm/9/default.nix
+++ b/pkgs/development/compilers/llvm/9/default.nix
@@ -4,7 +4,7 @@
 , buildLlvmTools # tools, but from the previous stage, for cross
 , targetLlvmLibraries # libraries, but from the next stage, for cross
 # This is the default binutils, but with *this* version of LLD rather
-# than the default LLVM verion's, if LLD is the choice. We use these for
+# than the default LLVM version's, if LLD is the choice. We use these for
 # the `useLLVM` bootstrapping below.
 , bootBintoolsNoLibc ?
     if stdenv.targetPlatform.linker == "lld"
diff --git a/pkgs/development/compilers/llvm/git/compiler-rt/default.nix b/pkgs/development/compilers/llvm/git/compiler-rt/default.nix
index 59ca5348fed4..3fcf1b7fea08 100644
--- a/pkgs/development/compilers/llvm/git/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/git/compiler-rt/default.nix
@@ -98,7 +98,7 @@ stdenv.mkDerivation {
       --replace "#include <assert.h>" ""
   '';
 
-  # Hack around weird upsream RPATH bug
+  # Hack around weird upstream RPATH bug
   postInstall = lib.optionalString (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isWasm) ''
     ln -s "$out/lib"/*/* "$out/lib"
   '' + lib.optionalString (useLLVM) ''
diff --git a/pkgs/development/compilers/llvm/git/default.nix b/pkgs/development/compilers/llvm/git/default.nix
index 0f45acffb279..965a3645692e 100644
--- a/pkgs/development/compilers/llvm/git/default.nix
+++ b/pkgs/development/compilers/llvm/git/default.nix
@@ -4,7 +4,7 @@
 , buildLlvmTools # tools, but from the previous stage, for cross
 , targetLlvmLibraries # libraries, but from the next stage, for cross
 # This is the default binutils, but with *this* version of LLD rather
-# than the default LLVM verion's, if LLD is the choice. We use these for
+# than the default LLVM version's, if LLD is the choice. We use these for
 # the `useLLVM` bootstrapping below.
 , bootBintoolsNoLibc ?
     if stdenv.targetPlatform.linker == "lld"
diff --git a/pkgs/development/compilers/llvm/rocm/compiler-rt/default.nix b/pkgs/development/compilers/llvm/rocm/compiler-rt/default.nix
index dfc21e7fe013..28892f9ffe84 100644
--- a/pkgs/development/compilers/llvm/rocm/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/rocm/compiler-rt/default.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
       --replace 'set(X86 i386)' 'set(X86 i386 i486 i586 i686)'
   '';
 
-  # Hack around weird upsream RPATH bug
+  # Hack around weird upstream RPATH bug
   postInstall = ''
     ln -s "$out/lib"/*/* "$out/lib"
     ln -s $out/lib/*/clang_rt.crtbegin-*.o $out/lib/crtbegin.o
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 38ed06e44ce7..9e95cce28275 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1967,7 +1967,7 @@ self: super: {
   # Issue reported upstream, no bug tracker url yet.
   darcs = doJailbreak super.darcs;
 
-  # Too strict verion bounds on cryptonite and github.
+  # Too strict version bounds on cryptonite and github.
   # PRs are merged, will be fixed next release or Hackage revision.
   nix-thunk = appendPatches [
     (fetchpatch {
@@ -1985,10 +1985,10 @@ self: super: {
     librarySystemDepends = [ pkgs.libmodbus ];
   }) super.libmodbus;
 
-  # 2021-04-02: Outdated optparse-applicative bound is fixed but not realeased on upstream.
+  # 2021-04-02: Outdated optparse-applicative bound is fixed but not released upstream.
   trial-optparse-applicative = assert super.trial-optparse-applicative.version == "0.0.0.0"; doJailbreak super.trial-optparse-applicative;
 
-  # 2021-04-02: Outdated optparse-applicative bound is fixed but not realeased on upstream.
+  # 2021-04-02: Outdated optparse-applicative bound is fixed but not released upstream.
   extensions = assert super.extensions.version == "0.0.0.1"; doJailbreak super.extensions;
 
   # 2021-04-02: iCalendar is basically unmaintained.
diff --git a/pkgs/development/interpreters/clisp/default.nix b/pkgs/development/interpreters/clisp/default.nix
index 926308f0d30c..5915d235450d 100644
--- a/pkgs/development/interpreters/clisp/default.nix
+++ b/pkgs/development/interpreters/clisp/default.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
 
   # First, replace port 9090 (rather low, can be used)
   # with 64237 (much higher, IANA private area, not
-  # anything rememberable).
+  # anything memorable).
   # Also remove reference to a type that disappeared from recent glibc
   # (seems the correct thing to do, found no reference to any solution)
   postPatch = ''
diff --git a/pkgs/development/interpreters/clisp/hg.nix b/pkgs/development/interpreters/clisp/hg.nix
index 7b10d2cad0e5..dd4c6cd770a7 100644
--- a/pkgs/development/interpreters/clisp/hg.nix
+++ b/pkgs/development/interpreters/clisp/hg.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
 
   # First, replace port 9090 (rather low, can be used)
   # with 64237 (much higher, IANA private area, not
-  # anything rememberable).
+  # anything memorable).
   # Also remove reference to a type that disappeared from recent glibc
   # (seems the correct thing to do, found no reference to any solution)
   postPatch = ''
diff --git a/pkgs/development/interpreters/racket/default.nix b/pkgs/development/interpreters/racket/default.nix
index 77dffd20595b..cc9746204feb 100644
--- a/pkgs/development/interpreters/racket/default.nix
+++ b/pkgs/development/interpreters/racket/default.nix
@@ -114,7 +114,7 @@ stdenv.mkDerivation rec {
   ;
 
   preBuild = lib.optionalString stdenv.isDarwin ''
-    # Cannot set DYLD_LIBRARY_PATH as an attr of this drv, becasue dynamic
+    # Cannot set DYLD_LIBRARY_PATH as an attr of this drv, because dynamic
     # linker environment variables like this are purged.
     # See: https://apple.stackexchange.com/a/212954/167199
 
diff --git a/pkgs/development/libraries/java/jffi/default.nix b/pkgs/development/libraries/java/jffi/default.nix
index c15a6ddb819c..289f88a68296 100644
--- a/pkgs/development/libraries/java/jffi/default.nix
+++ b/pkgs/development/libraries/java/jffi/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ libffi ] ;
 
   buildPhase = ''
-    # The pkg-config script in the build.xml doesn't work propery
+    # The pkg-config script in the build.xml doesn't work properly
     # set the lib path manually to work around this.
     export LIBFFI_LIBS="${libffi}/lib/libffi.so"
 
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
   checkPhase = ''
-    # The pkg-config script in the build.xml doesn't work propery
+    # The pkg-config script in the build.xml doesn't work properly
     # set the lib path manually to work around this.
     export LIBFFI_LIBS="${libffi}/lib/libffi.so"
 
diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
index c426ec922ae4..cc94f70dbe82 100644
--- a/pkgs/development/libraries/kerberos/heimdal.nix
+++ b/pkgs/development/libraries/kerberos/heimdal.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     "--enable-hdb-openldap-module"
     "--with-sqlite3=${sqlite.dev}"
 
-  # ugly, --with-libedit is not enought, it fall back to bundled libedit
+  # ugly, --with-libedit is not enough, it falls back to the bundled libedit
     "--with-libedit-include=${libedit.dev}/include"
     "--with-libedit-lib=${libedit}/lib"
     "--with-openssl=${openssl.dev}"
diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index 9b9938746caf..b73be3631f48 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (rec {
   setOutputFlags = false;
   outputDoc = "dev"; # single tiny man3 page
 
-  # For zlib's ./configure (as of verion 1.2.11), the order
+  # For zlib's ./configure (as of version 1.2.11), the order
   # of --static/--shared flags matters!
   # `--shared --static` builds only static libs, while
   # `--static --shared` builds both.
diff --git a/pkgs/development/python-modules/hg-commitsigs/default.nix b/pkgs/development/python-modules/hg-commitsigs/default.nix
index 5c195bfe19f1..6be631750854 100644
--- a/pkgs/development/python-modules/hg-commitsigs/default.nix
+++ b/pkgs/development/python-modules/hg-commitsigs/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     longDescription = ''
       This packages provides a Mercurial extension that lets you sign
       the changeset hash when you commit.  The signature is embedded
-      directly in the changeset itself; there wont be any extra
+      directly in the changeset itself; there won't be any extra
       commits.  Either GnuPG or OpenSSL can be used to sign the hashes.
     '';
     homepage = "https://foss.heptapod.net/mercurial/commitsigs";
diff --git a/pkgs/development/python-modules/pdfminer_six/default.nix b/pkgs/development/python-modules/pdfminer_six/default.nix
index b52106af285b..1fc1597d521b 100644
--- a/pkgs/development/python-modules/pdfminer_six/default.nix
+++ b/pkgs/development/python-modules/pdfminer_six/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   '';
 
   postPatch = ''
-    # Verion is not stored in repo, gets added by a GitHub action after tag is created
+    # Version is not stored in repo, gets added by a GitHub action after tag is created
     # https://github.com/pdfminer/pdfminer.six/pull/727
     substituteInPlace pdfminer/__init__.py --replace "__VERSION__" ${version}
   '';
diff --git a/pkgs/development/python-modules/pyasn/default.nix b/pkgs/development/python-modules/pyasn/default.nix
index b180226ec46c..3e6e400feac0 100644
--- a/pkgs/development/python-modules/pyasn/default.nix
+++ b/pkgs/development/python-modules/pyasn/default.nix
@@ -9,7 +9,7 @@ buildPythonPackage rec {
     sha256 = "sha256-6UK1SRY2Pse4tw6urs0OtOQe8bz0ojl7KabXFfzN+SU=";
   };
 
-  doCheck = false; # Tests require internet connection which wont work
+  doCheck = false; # Tests require internet connection which won't work
 
   pythonImportsCheck = [ "pyasn" ];
 
diff --git a/pkgs/development/python-modules/thinc/default.nix b/pkgs/development/python-modules/thinc/default.nix
index a25c8d235674..80d1946027fe 100644
--- a/pkgs/development/python-modules/thinc/default.nix
+++ b/pkgs/development/python-modules/thinc/default.nix
@@ -83,7 +83,7 @@ buildPythonPackage rec {
   preCheck = ''
     export PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH
 
-    # avoid local paths, relative imports wont resolve correctly
+    # avoid local paths, relative imports won't resolve correctly
     mv thinc/tests tests
     rm -r thinc
   '';
diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/default.nix b/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/default.nix
index 868599bde689..3acb125525f2 100644
--- a/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/default.nix
+++ b/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/default.nix
@@ -26,7 +26,7 @@ poetry2nix.mkPoetryApplication {
 
   postInstall = ''
     # Figure out the location of poetry.core
-    # As poetry.core is using the same root import name as the poetry package and the python module system wont look for the root
+    # As poetry.core is using the same root import name as the poetry package and the Python module system won't look for the root
     # in the separate second location we need to link poetry.core to poetry
     ln -s $(python -c 'import poetry.core; import os.path; print(os.path.dirname(poetry.core.__file__))') $out/${python.sitePackages}/poetry/core
 
diff --git a/pkgs/tools/bluetooth/bluez-alsa/default.nix b/pkgs/tools/bluetooth/bluez-alsa/default.nix
index a108d55c6b5a..599c76b2bb44 100644
--- a/pkgs/tools/bluetooth/bluez-alsa/default.nix
+++ b/pkgs/tools/bluetooth/bluez-alsa/default.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
       Some backstory: Bluez 5 removed built-in support for ALSA in favor of a
       generic interface for 3rd party appliations. Thereafter, PulseAudio
       implemented a backend for that interface and became the only way to get
-      Bluetooth audio with Bluez 5. Users prefering ALSA stayed on Bluez 4.
+      Bluetooth audio with Bluez 5. Users preferring ALSA stayed on Bluez 4.
       However, Bluez 4 eventually became deprecated.
 
       This package is a rebirth of a direct interface between ALSA and Bluez 5,
