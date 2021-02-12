From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhdhomerun: 20200907 -> 20210210
Date: Fri, 12 Feb 2021 16:01:04 +0000
Message-ID: <112915.patch.a4fd9fd42802@nixpkgs.nixlore.dev>
In-Reply-To: <112915@nixpkgs.nixlore.dev>
References: <112915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112915/commits/a4fd9fd4280240869b848fb09dcb099e9a125357
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libhdhomerun/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libhdhomerun/default.nix b/pkgs/development/libraries/libhdhomerun/default.nix
index ab0ad6fab23e..85df3bcd267c 100644
--- a/pkgs/development/libraries/libhdhomerun/default.nix
+++ b/pkgs/development/libraries/libhdhomerun/default.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libhdhomerun";
-  version = "20200907";
+  version = "20210210";
 
   src = fetchurl {
     url = "https://download.silicondust.com/hdhomerun/libhdhomerun_${version}.tgz";
-    sha256 = "1v80jk056ii2iv2w7sq24i3prjrbhxql5vqhafs7vq54qmwvgbnb";
+    sha256 = "sha256-uZY4mqbxJKbZ3B517HSehtBhAuKz5zWdVxY9TMbmM/g=";
   };
 
   patchPhase = lib.optionalString stdenv.isDarwin ''
