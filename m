From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python3Packages.gst-python: 1.22.2 -> 1.22.3
Date: Sun, 04 Jun 2023 19:42:10 +0000
Message-ID: <235957.patch.fcd981d29b4c@nixpkgs.nixlore.dev>
In-Reply-To: <235957@nixpkgs.nixlore.dev>
References: <235957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235957/commits/fcd981d29b4c56e8a1f070e8bc3585d3793c148a
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1494009afb85d61d37c44567bd5ad7ac9cb02795)
---
 pkgs/development/python-modules/gst-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
index 17bf2042cdc4..386dd82e8296 100644
--- a/pkgs/development/python-modules/gst-python/default.nix
+++ b/pkgs/development/python-modules/gst-python/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "gst-python";
-  version = "1.22.2";
+  version = "1.22.3";
 
   format = "other";
 
@@ -22,7 +22,7 @@ buildPythonPackage rec {
 
   src = fetchurl {
     url = "${meta.homepage}/src/gst-python/${pname}-${version}.tar.xz";
-    hash = "sha256-vvKz2Czkvka3dbG7VjBcEAPuAbU1pTqC+f6JJJchU60=";
+    hash = "sha256-cL7T+r5jS8Yi723k5uscM7yc79ZL2rIA9voxa0aMcxw=";
   };
 
   # Python 2.x is not supported.
