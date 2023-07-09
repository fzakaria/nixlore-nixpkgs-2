From: "Craig Younkins" <cyounkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nut: 2.7.4 -> 2.8.0"
Date: Sun, 09 Jul 2023 01:49:36 +0000
Message-ID: <242384.patch.919caf590309@nixpkgs.nixlore.dev>
In-Reply-To: <242384@nixpkgs.nixlore.dev>
References: <242384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242384/commits/919caf590309b7c1c682b7b7aeb7858de7f6cd19
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 47cfb7f0906f3cb877aa9a9c348ca8709deec141.
---
 pkgs/applications/misc/nut/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/nut/default.nix b/pkgs/applications/misc/nut/default.nix
index 45db4d479775..31adb54ac71f 100644
--- a/pkgs/applications/misc/nut/default.nix
+++ b/pkgs/applications/misc/nut/default.nix
@@ -4,10 +4,10 @@
 
 stdenv.mkDerivation rec {
   pname = "nut";
-  version = "2.8.0";
+  version = "2.7.4";
 
   src = fetchurl {
-    url = "https://networkupstools.org/source/${lib.versions.majorMinor version}/${pname}-${version}.tar.gz";
+    url = "https://networkupstools.org/source/2.7/${pname}-${version}.tar.gz";
     sha256 = "19r5dm07sfz495ckcgbfy0pasx0zy3faa0q7bih69lsjij8q43lq";
   };
 
