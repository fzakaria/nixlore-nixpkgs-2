From: "Luke Gorrie" <luke@nuddy.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] fixup! lisp-modules/lisp-packages.nix: Add mgl and mgl-mat (non-Quicklisp)
Date: Tue, 19 Oct 2021 13:05:24 +0000
Message-ID: <142209.patch.1c2384334956@nixpkgs.nixlore.dev>
In-Reply-To: <142209@nixpkgs.nixlore.dev>
References: <142209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142209/commits/1c2384334956226bdcb6f5f0bc42dd706a69284e
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/lisp-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lisp-modules/lisp-packages.nix b/pkgs/development/lisp-modules/lisp-packages.nix
index 5d0ddd367a99..98a44334f01d 100644
--- a/pkgs/development/lisp-modules/lisp-packages.nix
+++ b/pkgs/development/lisp-modules/lisp-packages.nix
@@ -214,11 +214,11 @@ let lispPackages = rec {
       alexandria closer-mop array-operations lla cl-reexport mgl-mat mgl-pax
       named-readtables pythonic-string-reader
     ];
-    src = {
+    src = pkgs.fetchFromGitHub {
       owner = "melisgl";
       repo = "mgl";
       rev = "e697791a9bcad3b6e7b3845246a2aa55238cfef7";
-      sha256 = "1bcg13g7qb3dr8z50aihdjqa6miz5ivlc9wsj2csgv1km1mak2k0";
+      sha256 = "sha256:09sf7nq7nmf9q7bh3a5ygl2i2n0nhrx5fk2kv5ili0ckv7g9x72s";
       # date = 2021-10-18T14:15+02:00
     };
     packageName = "mgl";
