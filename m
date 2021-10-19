From: "Luke Gorrie" <luke@nuddy.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] fixup! lisp-modules/lisp-packages.nix: Add mgl and mgl-mat (non-Quicklisp)
Date: Tue, 19 Oct 2021 13:05:25 +0000
Message-ID: <142209.patch.11616d49a4f9@nixpkgs.nixlore.dev>
In-Reply-To: <142209@nixpkgs.nixlore.dev>
References: <142209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142209/commits/11616d49a4f9926d6fdcbe778c0b144f614a9c7f
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/lisp-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/lisp-modules/lisp-packages.nix b/pkgs/development/lisp-modules/lisp-packages.nix
index 98a44334f01d..b4c56eb95ef4 100644
--- a/pkgs/development/lisp-modules/lisp-packages.nix
+++ b/pkgs/development/lisp-modules/lisp-packages.nix
@@ -221,6 +221,7 @@ let lispPackages = rec {
       sha256 = "sha256:09sf7nq7nmf9q7bh3a5ygl2i2n0nhrx5fk2kv5ili0ckv7g9x72s";
       # date = 2021-10-18T14:15+02:00
     };
+    buildSystems = [ "mgl" "mgl/test" ];
     packageName = "mgl";
     parasites = [ "mgl/test" ];
     asdFilesToKeep = [ "mgl.asd" "mgl-example.asd" "gnuplot/mgl-gnuplot.asd" "visuals/mgl-visuals.asd" ];
@@ -242,7 +243,7 @@ let lispPackages = rec {
       # date = 2021-10-18T14:15+02:00
     };
     packageName = "mgl-mat";
-    buildSystems = [ "mgl-mat" ];
+    buildSystems = [ "mgl-mat" "mgl-mat/test" ];
     parasites = [ "mgl-mat/test" ];
     asdFilesToKeep = [ "mgl-mat.asd" ];
   };
