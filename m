From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/64] treewide: fix misspellings of "available"
Date: Thu, 12 May 2022 06:17:57 +0000
Message-ID: <172663.patch.3cee4646cf9d@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/3cee4646cf9d62ef236708886a6207a55193ec99
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.xml                       | 2 +-
 nixos/modules/services/misc/nix-daemon.nix                   | 4 ++--
 nixos/modules/services/torrent/deluge.nix                    | 2 +-
 pkgs/applications/audio/spotify/update.sh                    | 4 ++--
 pkgs/applications/audio/tetraproc/default.nix                | 2 +-
 pkgs/applications/gis/qgis/unwrapped-ltr.nix                 | 2 +-
 pkgs/applications/gis/qgis/unwrapped.nix                     | 2 +-
 pkgs/applications/science/electronics/qucs-s/default.nix     | 2 +-
 pkgs/applications/video/kodi/unwrapped.nix                   | 2 +-
 pkgs/applications/window-managers/herbstluftwm/default.nix   | 2 +-
 pkgs/build-support/source-from-head-fun.nix                  | 2 +-
 pkgs/desktops/enlightenment/efl/default.nix                  | 2 +-
 pkgs/development/compilers/solc/default.nix                  | 2 +-
 pkgs/development/libraries/audio/vamp-plugin-sdk/default.nix | 2 +-
 pkgs/games/dwarf-fortress/game.nix                           | 2 +-
 pkgs/games/minecraft-servers/update.py                       | 2 +-
 16 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/misc/gitlab.xml b/nixos/modules/services/misc/gitlab.xml
index 40424c5039a2..9816fdac7dd7 100644
--- a/nixos/modules/services/misc/gitlab.xml
+++ b/nixos/modules/services/misc/gitlab.xml
@@ -141,7 +141,7 @@ services.gitlab = {
    </para>
 
    <para>
-    A list of all availabe rake tasks can be obtained by running:
+    A list of all available rake tasks can be obtained by running:
 <screen>
 <prompt>$ </prompt>sudo -u git -H gitlab-rake -T
 </screen>
diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index a4d2d10af70f..3868c525a02f 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -598,7 +598,7 @@ in
 
                 By default, pseudo-features <literal>nixos-test</literal>, <literal>benchmark</literal>,
                 and <literal>big-parallel</literal> used in Nixpkgs are set, <literal>kvm</literal>
-                is also included in it is avaliable.
+                is also included in it is available.
               '';
             };
 
@@ -634,7 +634,7 @@ in
           <citerefentry>
             <refentrytitle>nix.conf</refentrytitle>
             <manvolnum>5</manvolnum>
-          </citerefentry> for avalaible options.
+          </citerefentry> for available options.
           The value declared here will be translated directly to the key-value pairs Nix expects.
           </para>
           <para>
diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
index cb0da9e83b42..b694cbc97aa3 100644
--- a/nixos/modules/services/torrent/deluge.nix
+++ b/nixos/modules/services/torrent/deluge.nix
@@ -66,7 +66,7 @@ in {
             <literal>true</literal>. String values must be quoted, integer and
             boolean values must not. See
             <link xlink:href="https://git.deluge-torrent.org/deluge/tree/deluge/core/preferencesmanager.py#n41"/>
-            for the availaible options.
+            for the available options.
           '';
         };
 
diff --git a/pkgs/applications/audio/spotify/update.sh b/pkgs/applications/audio/spotify/update.sh
index a8836214f2fc..f4c8b50641d3 100755
--- a/pkgs/applications/audio/spotify/update.sh
+++ b/pkgs/applications/audio/spotify/update.sh
@@ -3,7 +3,7 @@
 
 
 # executing this script without arguments will
-# - find the newest stable spotify version avaiable on snapcraft (https://snapcraft.io/spotify)
+# - find the newest stable spotify version available on snapcraft (https://snapcraft.io/spotify)
 # - read the current spotify version from the current nix expression
 # - update the nix expression if the versions differ
 # - try to build the updated version, exit if that fails
@@ -24,7 +24,7 @@ spotify_nix="$nixpkgs/pkgs/applications/audio/spotify/default.nix"
 
 
 #
-# find the newest stable spotify version avaiable on snapcraft
+# find the newest stable spotify version available on snapcraft
 #
 
 # create bash array from snap info
diff --git a/pkgs/applications/audio/tetraproc/default.nix b/pkgs/applications/audio/tetraproc/default.nix
index b5012029480e..806f01dc1217 100644
--- a/pkgs/applications/audio/tetraproc/default.nix
+++ b/pkgs/applications/audio/tetraproc/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   '';
 
   postInstall = ''
-    # Make sure Jack is avalable in $PATH for tetraproc
+    # Make sure Jack is available in $PATH for tetraproc
     wrapProgram $out/bin/tetraproc --prefix PATH : "${jack2}/bin"
   '';
 
diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
index e6bf2250b64a..a2328188e67b 100644
--- a/pkgs/applications/gis/qgis/unwrapped-ltr.nix
+++ b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
@@ -137,7 +137,7 @@ in mkDerivation rec {
     ++ lib.optional withGrass "-DGRASS_PREFIX7=${grass}/grass78";
 
   postFixup = lib.optionalString withGrass ''
-    # grass has to be availble on the command line even though we baked in
+    # grass has to be available on the command line even though we baked in
     # the path at build time using GRASS_PREFIX
     wrapProgram $out/bin/qgis \
       --prefix PATH : ${lib.makeBinPath [ grass ]}
diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
index 32ee893cbaa1..74cdd7b2cd4c 100644
--- a/pkgs/applications/gis/qgis/unwrapped.nix
+++ b/pkgs/applications/gis/qgis/unwrapped.nix
@@ -137,7 +137,7 @@ in mkDerivation rec {
     ++ lib.optional withGrass "-DGRASS_PREFIX7=${grass}/grass78";
 
   postFixup = lib.optionalString withGrass ''
-    # grass has to be availble on the command line even though we baked in
+    # grass has to be available on the command line even though we baked in
     # the path at build time using GRASS_PREFIX
     wrapProgram $out/bin/qgis \
       --prefix PATH : ${lib.makeBinPath [ grass ]}
diff --git a/pkgs/applications/science/electronics/qucs-s/default.nix b/pkgs/applications/science/electronics/qucs-s/default.nix
index 6507198a790f..d6801b1b4fa3 100644
--- a/pkgs/applications/science/electronics/qucs-s/default.nix
+++ b/pkgs/applications/science/electronics/qucs-s/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ flex bison qt4 libX11 gperf adms ] ++ kernels;
 
   preConfigure = ''
-    # Make custom kernels avaible from qucs-s
+    # Make custom kernels available from qucs-s
     gappsWrapperArgs+=(--prefix PATH ":" ${lib.makeBinPath kernels})
   '';
 
diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index a37e5c92e241..8bc3b4d75433 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -34,7 +34,7 @@
 , buildPackages
 }:
 
-assert usbSupport -> !udevSupport; # libusb-compat-0_1 won't be used if udev is avaliable
+assert usbSupport -> !udevSupport; # libusb-compat-0_1 won't be used if udev is available
 assert gbmSupport || waylandSupport || x11Support;
 
 let
diff --git a/pkgs/applications/window-managers/herbstluftwm/default.nix b/pkgs/applications/window-managers/herbstluftwm/default.nix
index e999a458d13a..8c3e0e94dfe0 100644
--- a/pkgs/applications/window-managers/herbstluftwm/default.nix
+++ b/pkgs/applications/window-managers/herbstluftwm/default.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
     python3.pkgs.pytestCheckHook
   ];
 
-  # make the package's module avalaible
+  # make the package's module available
   preCheck = ''
     export PYTHONPATH="$PYTHONPATH:../python"
   '';
diff --git a/pkgs/build-support/source-from-head-fun.nix b/pkgs/build-support/source-from-head-fun.nix
index 938df1efd18a..31090df5dbd1 100644
--- a/pkgs/build-support/source-from-head-fun.nix
+++ b/pkgs/build-support/source-from-head-fun.nix
@@ -6,7 +6,7 @@
    app --publish
    to create source snapshots
 
-   The documentation is availible at https://github.com/MarcWeber/nix-repository-manager/raw/master/README
+   The documentation is available at https://github.com/MarcWeber/nix-repository-manager/raw/master/README
 
 */
 { config }:
diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index 21b31dfa6a79..3a2af90acdb7 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -145,7 +145,7 @@ stdenv.mkDerivation rec {
   mesonFlags = [
     "--buildtype=release"
     "-D build-tests=false" # disable build tests, which are not working
-    "-D ecore-imf-loaders-disabler=ibus,scim" # ibus is disabled by default, scim is not availabe in nixpkgs
+    "-D ecore-imf-loaders-disabler=ibus,scim" # ibus is disabled by default, scim is not available in nixpkgs
     "-D embedded-lz4=false"
     "-D fb=true"
     "-D network-backend=connman"
diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
index 6594872a258f..3952a468b3f8 100644
--- a/pkgs/development/compilers/solc/default.nix
+++ b/pkgs/development/compilers/solc/default.nix
@@ -97,7 +97,7 @@ let
       done <   <(find . -type d -print0)
 
       pushd ..
-      # IPC tests need aleth avaliable, so we disable it
+      # IPC tests need aleth available, so we disable it
       sed -i "s/IPC_ENABLED=true/IPC_ENABLED=false\nIPC_FLAGS=\"--no-ipc\"/" ./scripts/tests.sh
       for i in ./scripts/*.sh ./scripts/*.py ./test/*.sh ./test/*.py; do
         patchShebangs "$i"
diff --git a/pkgs/development/libraries/audio/vamp-plugin-sdk/default.nix b/pkgs/development/libraries/audio/vamp-plugin-sdk/default.nix
index 65ce6580dcec..4173298d73de 100644
--- a/pkgs/development/libraries/audio/vamp-plugin-sdk/default.nix
+++ b/pkgs/development/libraries/audio/vamp-plugin-sdk/default.nix
@@ -1,5 +1,5 @@
 # set VAMP_PATH ?
-# plugins availible on sourceforge and http://www.vamp-plugins.org/download.html (various licenses)
+# plugins available on sourceforge and http://www.vamp-plugins.org/download.html (various licenses)
 
 { lib, stdenv, fetchFromGitHub, pkg-config, libsndfile }:
 
diff --git a/pkgs/games/dwarf-fortress/game.nix b/pkgs/games/dwarf-fortress/game.nix
index e4b7349a6902..51adcbee7a26 100644
--- a/pkgs/games/dwarf-fortress/game.nix
+++ b/pkgs/games/dwarf-fortress/game.nix
@@ -21,7 +21,7 @@ let
   homepage = "http://www.bay12games.com/dwarves/";
 
   # Map Dwarf Fortress platform names to Nixpkgs platform names.
-  # Other srcs are avilable like 32-bit mac & win, but I have only
+  # Other srcs are available like 32-bit mac & win, but I have only
   # included the ones most likely to be needed by Nixpkgs users.
   platforms = {
     x86_64-linux = "linux";
diff --git a/pkgs/games/minecraft-servers/update.py b/pkgs/games/minecraft-servers/update.py
index 0e7f10a8c932..7ce621e5ba34 100755
--- a/pkgs/games/minecraft-servers/update.py
+++ b/pkgs/games/minecraft-servers/update.py
@@ -67,7 +67,7 @@ class Version(DataClassJsonMixin):
         """
         If the version has a server download available, return the Download
         object for the server download. If the version does not have a server
-        download avilable, return None.
+        download available, return None.
         """
         downloads = self.get_downloads()
         if "server" in downloads:
