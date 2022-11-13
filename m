From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kgalkowski@comscore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] sbclPackages: fixed cl-gtk2-{gdk,glib,pango}
Date: Sun, 13 Nov 2022 23:49:13 +0000
Message-ID: <201101.patch.118863c4f297@nixpkgs.nixlore.dev>
In-Reply-To: <201101@nixpkgs.nixlore.dev>
References: <201101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201101/commits/118863c4f2973571263656f2accb9c75a7d28b56
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules-new/ql.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/lisp-modules-new/ql.nix b/pkgs/development/lisp-modules-new/ql.nix
index 1eca377aa4d2..b311520b6d66 100644
--- a/pkgs/development/lisp-modules-new/ql.nix
+++ b/pkgs/development/lisp-modules-new/ql.nix
@@ -33,6 +33,15 @@ let
     cl-pango = pkg: {
       nativeLibs = [ pango ];
     };
+    cl-gtk2-gdk = pkg: {
+      nativeLibs = [ gtk2-x11 ];
+    };
+    cl-gtk2-glib = pkg: {
+      nativeLibs = [ glib ];
+    };
+    cl-gtk2-pango = pkg: {
+      nativeLibs = [ pango ];
+    };
     cl-cffi-gtk-gdk = pkg: {
       nativeLibs = [ gtk3 ];
     };
