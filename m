From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/40] kio-extras: add dependency kactivities-stats
Date: Sat, 26 Dec 2020 21:04:48 +0000
Message-ID: <107666.patch.31bce18d58bd@nixpkgs.nixlore.dev>
In-Reply-To: <107666@nixpkgs.nixlore.dev>
References: <107666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107666/commits/31bce18d58bd537dd25af0faad6fa1c8f70b9016
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/kio-extras.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/kde/kio-extras.nix b/pkgs/applications/kde/kio-extras.nix
index 3135dd987118..84fcea221fed 100644
--- a/pkgs/applications/kde/kio-extras.nix
+++ b/pkgs/applications/kde/kio-extras.nix
@@ -1,6 +1,6 @@
 {
   mkDerivation, lib, extra-cmake-modules, kdoctools, shared-mime-info,
-  exiv2, kactivities, karchive, kbookmarks, kconfig, kconfigwidgets,
+  exiv2, kactivities, kactivities-stats, karchive, kbookmarks, kconfig, kconfigwidgets,
   kcoreaddons, kdbusaddons, kdsoap, kguiaddons, kdnssd, kiconthemes, ki18n, kio,
   khtml, kdelibs4support, kpty, syntax-highlighting, libmtp, libssh, libtirpc, openexr,
   ilmbase, openslp, phonon, qtsvg, samba, solid, gperf, taglib
@@ -14,10 +14,10 @@ mkDerivation {
   };
   nativeBuildInputs = [ extra-cmake-modules kdoctools shared-mime-info ];
   buildInputs = [
-    exiv2 kactivities karchive kbookmarks kconfig kconfigwidgets kcoreaddons
-    kdbusaddons kdsoap kguiaddons kdnssd kiconthemes ki18n kio khtml
-    kdelibs4support kpty syntax-highlighting libmtp libssh libtirpc openexr openslp
-    phonon qtsvg samba solid gperf taglib
+    exiv2 kactivities kactivities-stats karchive kbookmarks kconfig kconfigwidgets
+    kcoreaddons kdbusaddons kdsoap kguiaddons kdnssd kiconthemes ki18n kio
+    khtml kdelibs4support kpty syntax-highlighting libmtp libssh libtirpc openexr
+    openslp phonon qtsvg samba solid gperf taglib
   ];
   CXXFLAGS = [ "-I${ilmbase.dev}/include/OpenEXR" ];
 }
