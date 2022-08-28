From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appstream: 0.15.2 -> 0.15.5
Date: Sun, 28 Aug 2022 07:41:49 +0000
Message-ID: <188568.patch.815009fe0530@nixpkgs.nixlore.dev>
In-Reply-To: <188568@nixpkgs.nixlore.dev>
References: <188568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188568/commits/815009fe0530f432dc648035a6a445eeefcc973c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/appstream/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/appstream/default.nix b/pkgs/development/libraries/appstream/default.nix
index 56268146c5db..68453c56942b 100644
--- a/pkgs/development/libraries/appstream/default.nix
+++ b/pkgs/development/libraries/appstream/default.nix
@@ -27,7 +27,7 @@
 
 stdenv.mkDerivation rec {
   pname = "appstream";
-  version = "0.15.2";
+  version = "0.15.5";
   # When bumping this package, please also check whether
   # fix-build-for-qt-olderthan-514.patch still applies by
   # building libsForQt512.appstream-qt.
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     owner = "ximion";
     repo = "appstream";
     rev = "v${version}";
-    sha256 = "sha256-/JZ49wjtcInbGUOVVjevVSrLCHcA60FMT165rhfb78Q=";
+    sha256 = "sha256-KVZCtu1w5FMgXZMiSW55rbrI6W/A9zWWKKvACtk/jjk=";
   };
 
   patches = [
