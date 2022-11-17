From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/text/xpaste/default.nix
Date: Thu, 17 Nov 2022 07:22:54 +0000
Message-ID: <201602.patch.d7251c9d296d@nixpkgs.nixlore.dev>
In-Reply-To: <201602@nixpkgs.nixlore.dev>
References: <201602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201602/commits/d7251c9d296d7f88452d0eaccdc631117af47d8b
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/xpaste/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/text/xpaste/default.nix b/pkgs/tools/text/xpaste/default.nix
index 9432d68f2140..4c3bb82b7161 100644
--- a/pkgs/tools/text/xpaste/default.nix
+++ b/pkgs/tools/text/xpaste/default.nix
@@ -21,13 +21,13 @@ python3Packages.buildPythonApplication rec {
   ];
 
   patches = [
-  (fetchpatch {
-    # https://github.com/ossobv/xpaste/pull/6
-    name = "fix-function-call-after-wayland-update.patch";
-    url = "https://github.com/ossobv/xpaste/commit/47412738dad4b5fc8bc287ead23c8440bfdc547d.patch";
-    hash = "sha256-t4LZG600AsFTtKjXCxioGcAP4YcHIdQ/fVMIYjsunuA=";
-  })
-];
+    (fetchpatch {
+      # https://github.com/ossobv/xpaste/pull/6
+      name = "fix-function-call-after-wayland-update.patch";
+      url = "https://github.com/ossobv/xpaste/commit/47412738dad4b5fc8bc287ead23c8440bfdc547d.patch";
+      hash = "sha256-t4LZG600AsFTtKjXCxioGcAP4YcHIdQ/fVMIYjsunuA=";
+    })
+  ];
 
   # no tests, no python module to import, no version output to check
   doCheck = false;
