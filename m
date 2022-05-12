From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/64] treewide: fix misspellings of "utilities"
Date: Thu, 12 May 2022 06:17:47 +0000
Message-ID: <172663.patch.4b81f66d1907@nixpkgs.nixlore.dev>
In-Reply-To: <172663@nixpkgs.nixlore.dev>
References: <172663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172663/commits/4b81f66d1907557dcfeaf5cba08ed9d9efc97c1f
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/iproute2mac/default.nix | 2 +-
 pkgs/os-specific/linux/sysfsutils/default.nix   | 2 +-
 pkgs/top-level/all-packages.nix                 | 6 +++---
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/darwin/iproute2mac/default.nix b/pkgs/os-specific/darwin/iproute2mac/default.nix
index 915ef7c91588..9ddcfde520e2 100644
--- a/pkgs/os-specific/darwin/iproute2mac/default.nix
+++ b/pkgs/os-specific/darwin/iproute2mac/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://github.com/brona/iproute2mac";
-    description = "CLI wrapper for basic network utilites on Mac OS X inspired with iproute2 on Linux systems - ip command.";
+    description = "CLI wrapper for basic network utilities on Mac OS X inspired with iproute2 on Linux systems - ip command.";
     license = licenses.mit;
     maintainers = with maintainers; [ flokli ];
     platforms = platforms.darwin;
diff --git a/pkgs/os-specific/linux/sysfsutils/default.nix b/pkgs/os-specific/linux/sysfsutils/default.nix
index b5f067fffd72..88c47e809d44 100644
--- a/pkgs/os-specific/linux/sysfsutils/default.nix
+++ b/pkgs/os-specific/linux/sysfsutils/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     homepage = "http://linux-diag.sourceforge.net/Sysfsutils.html";
     longDescription =
       ''
-        These are a set of utilites built upon sysfs, a new virtual
+        These are a set of utilities built upon sysfs, a new virtual
         filesystem in Linux kernel versions 2.5+ that exposes a system's
         device tree.
       '';
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 52dc126fd1bf..6f86e44dfd01 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26246,7 +26246,7 @@ with pkgs;
     };
   };
   gnuradioPackages = lib.recurseIntoAttrs gnuradio.pkgs;
-  # A build without gui components and other utilites not needed for end user
+  # A build without gui components and other utilities not needed for end user
   # libraries
   gnuradioMinimal = gnuradio.override {
     doWrap = false;
@@ -26278,7 +26278,7 @@ with pkgs;
     };
   };
   gnuradio3_9Packages = lib.recurseIntoAttrs gnuradio.pkgs;
-  # A build without gui components and other utilites not needed for end user
+  # A build without gui components and other utilities not needed for end user
   # libraries
   gnuradio3_9Minimal = gnuradio.override {
     doWrap = false;
@@ -26310,7 +26310,7 @@ with pkgs;
     };
   };
   gnuradio3_8Packages = lib.recurseIntoAttrs gnuradio3_8.pkgs;
-  # A build without gui components and other utilites not needed if gnuradio is
+  # A build without gui components and other utilities not needed if gnuradio is
   # used as a c++ library.
   gnuradio3_8Minimal = gnuradio3_8.override {
     doWrap = false;
