From: "Michael White" <michael.p.m.white@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lisp-packages: Fix whitespace
Date: Tue, 12 Jan 2021 01:39:13 +0000
Message-ID: <109066.patch.d405d8972720@nixpkgs.nixlore.dev>
In-Reply-To: <109066@nixpkgs.nixlore.dev>
References: <109066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109066/commits/d405d8972720750dc61befe96bc4c90a96ad774c
X-GitHub-Login: michael-p-m-white
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace a tab with spaces to fix a failing EditorConfig check.
---
 pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix b/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix
index b1fa379a1ed7..412fd4b8dee5 100644
--- a/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix
+++ b/pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix
@@ -81,7 +81,7 @@ in
       postInstall = ((x.overrides y).postInstall or "") + ''
         export NIX_LISP_ASDF_PATHS="$NIX_LISP_ASDF_PATHS
 $out/lib/common-lisp/query-fs"
-	export HOME=$PWD
+        export HOME=$PWD
         export NIX_LISP_PRELAUNCH_HOOK="nix_lisp_build_system query-fs \
                     '(function query-fs:run-fs-with-cmdline-args)' '$linkedSystems'"
         "$out/bin/query-fs-lisp-launcher.sh"
