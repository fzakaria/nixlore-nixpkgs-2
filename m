From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs29: 29.1-rc1 -> 29.1
Date: Sun, 06 Aug 2023 10:43:23 +0000
Message-ID: <247496.patch.a6604e5ed66d@nixpkgs.nixlore.dev>
In-Reply-To: <247496@nixpkgs.nixlore.dev>
References: <247496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247496/commits/a6604e5ed66d45180efb2fac2010aa3b29fcc418
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chanelog: https://www.gnu.org/savannah-checkouts/gnu/emacs/news/NEWS.29.1
---
 pkgs/applications/editors/emacs/sources.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 91a60d5145b0..8ce89823b4e9 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -50,12 +50,12 @@ in
 
   emacs29 = import ./generic.nix {
     pname = "emacs";
-    version = "29.1-rc1";
+    version = "29.1";
     variant = "mainline";
     src = fetchFromSavannah {
       repo = "emacs";
-      rev = "29.1-rc1";
-      hash = "sha256-p0lBSKsHrFwYTqO5UVIF/PgiqwdhYQE4oUVcPtd+gsU=";
+      rev = "29.1";
+      hash = "sha256-3HDCwtOKvkXwSULf3W7YgTz4GV8zvYnh2RrL28qzGKg=";
     };
 
     meta = mainlineMeta;
@@ -78,7 +78,7 @@ in
       longDescription = mainlineMeta.longDescription + ''
 
         This release is built from Mitsuharu Yamamoto's patched source code
-        tailoired for MacOS X.
+        tailored for MacOS X.
       '';
       inherit (mainlineMeta) license maintainers;
       platforms = lib.platforms.darwin;
