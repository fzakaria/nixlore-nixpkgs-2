From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gxemul: 0.6.2 -> 0.6.3
Date: Fri, 19 Feb 2021 07:57:34 +0000
Message-ID: <113672.patch.0a9c2689fcec@nixpkgs.nixlore.dev>
In-Reply-To: <113672@nixpkgs.nixlore.dev>
References: <113672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113672/commits/0a9c2689fcec2bc5a31d3354760754236bee8fc4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/gxemul/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/gxemul/default.nix b/pkgs/misc/emulators/gxemul/default.nix
index 3149ccaaaac0..f89a7c010062 100644
--- a/pkgs/misc/emulators/gxemul/default.nix
+++ b/pkgs/misc/emulators/gxemul/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gxemul";
-  version = "0.6.2";
+  version = "0.6.3";
 
   src = fetchurl {
     url = "http://gavare.se/gxemul/src/gxemul-${version}.tar.gz";
-    sha256 = "0iqmazfn7ss5n27m1a9n9nps3vzhag1phzb7qw0wgczycmwsq0x7";
+    sha256 = "sha256-FjYE1IiCGOX9vGhYufwewWB9AF6tvsQk86lmPh8phu0=";
   };
 
   configurePhase = "./configure";
