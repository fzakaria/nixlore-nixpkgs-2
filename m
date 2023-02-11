From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lispPackages_new.sbclPackages.cl-freeimage: fix build
Date: Sat, 11 Feb 2023 11:41:12 +0000
Message-ID: <215811.patch.ee43b5814287@nixpkgs.nixlore.dev>
In-Reply-To: <215811@nixpkgs.nixlore.dev>
References: <215811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215811/commits/ee43b5814287b3641ce1d041a7cd59c1c5e8a631
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules-new/ql.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/lisp-modules-new/ql.nix b/pkgs/development/lisp-modules-new/ql.nix
index aa04a8dce2e2..0367d9ec3623 100644
--- a/pkgs/development/lisp-modules-new/ql.nix
+++ b/pkgs/development/lisp-modules-new/ql.nix
@@ -51,6 +51,9 @@ let
       nativeBuildInputs = [ pkgs.libdevil ];
       nativeLibs = [ pkgs.libdevil ];
     };
+    cl-freeimage = pkg: {
+      nativeLibs = [ freeimage ];
+    };
     cl-freetype2 = pkg: {
       nativeLibs = [ freetype ];
       nativeBuildInputs = [ freetype ];
