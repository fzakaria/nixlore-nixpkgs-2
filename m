From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python37: remove leftover files
Date: Mon, 16 Jan 2023 11:54:37 +0000
Message-ID: <211079.patch.dde298c12623@nixpkgs.nixlore.dev>
In-Reply-To: <211079@nixpkgs.nixlore.dev>
References: <211079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211079/commits/dde298c12623af9e1b84a0459fb0c2de73cda7dd
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/cpython/docs/3.7-html.nix          | 20 -------------------
 .../python/cpython/docs/3.7-pdf-a4.nix        | 20 -------------------
 .../python/cpython/docs/3.7-pdf-letter.nix    | 20 -------------------
 .../python/cpython/docs/3.7-text.nix          | 20 -------------------
 4 files changed, 80 deletions(-)
 delete mode 100644 pkgs/development/interpreters/python/cpython/docs/3.7-html.nix
 delete mode 100644 pkgs/development/interpreters/python/cpython/docs/3.7-pdf-a4.nix
 delete mode 100644 pkgs/development/interpreters/python/cpython/docs/3.7-pdf-letter.nix
 delete mode 100644 pkgs/development/interpreters/python/cpython/docs/3.7-text.nix

diff --git a/pkgs/development/interpreters/python/cpython/docs/3.7-html.nix b/pkgs/development/interpreters/python/cpython/docs/3.7-html.nix
deleted file mode 100644
index 2e399aa52fcd..000000000000
--- a/pkgs/development/interpreters/python/cpython/docs/3.7-html.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-# This file was generated and will be overwritten by ./generate.sh
-
-{ stdenv, fetchurl, lib }:
-
-stdenv.mkDerivation rec {
-  pname = "python37-docs-html";
-  version = "3.7.2";
-
-  src = fetchurl {
-    url = "http://docs.python.org/ftp/python/doc/${version}/python-${version}-docs-html.tar.bz2";
-    sha256 = "19wbrawpdam09fmyipfy92sxwn1rl93v8jkfqsfx028qhvzf0422";
-  };
-  installPhase = ''
-    mkdir -p $out/share/doc/python37
-    cp -R ./ $out/share/doc/python37/html
-  '';
-  meta = {
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.7-pdf-a4.nix b/pkgs/development/interpreters/python/cpython/docs/3.7-pdf-a4.nix
deleted file mode 100644
index 9879a26be525..000000000000
--- a/pkgs/development/interpreters/python/cpython/docs/3.7-pdf-a4.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-# This file was generated and will be overwritten by ./generate.sh
-
-{ stdenv, fetchurl, lib }:
-
-stdenv.mkDerivation rec {
-  pname = "python37-docs-pdf-a4";
-  version = "3.7.2";
-
-  src = fetchurl {
-    url = "http://docs.python.org/ftp/python/doc/${version}/python-${version}-docs-pdf-a4.tar.bz2";
-    sha256 = "0vdx762m30hjaabn6w88awcj2qpbz0b6z59zn9wmamd35k59lfba";
-  };
-  installPhase = ''
-    mkdir -p $out/share/doc/python37
-    cp -R ./ $out/share/doc/python37/pdf-a4
-  '';
-  meta = {
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.7-pdf-letter.nix b/pkgs/development/interpreters/python/cpython/docs/3.7-pdf-letter.nix
deleted file mode 100644
index 7c58c45776e7..000000000000
--- a/pkgs/development/interpreters/python/cpython/docs/3.7-pdf-letter.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-# This file was generated and will be overwritten by ./generate.sh
-
-{ stdenv, fetchurl, lib }:
-
-stdenv.mkDerivation rec {
-  pname = "python37-docs-pdf-letter";
-  version = "3.7.2";
-
-  src = fetchurl {
-    url = "http://docs.python.org/ftp/python/doc/${version}/python-${version}-docs-pdf-letter.tar.bz2";
-    sha256 = "17g57vlyvqx0k916q84q2pcx7y8myw0fda9fvg9kh0ph930c837x";
-  };
-  installPhase = ''
-    mkdir -p $out/share/doc/python37
-    cp -R ./ $out/share/doc/python37/pdf-letter
-  '';
-  meta = {
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.7-text.nix b/pkgs/development/interpreters/python/cpython/docs/3.7-text.nix
deleted file mode 100644
index 641e4913f65a..000000000000
--- a/pkgs/development/interpreters/python/cpython/docs/3.7-text.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-# This file was generated and will be overwritten by ./generate.sh
-
-{ stdenv, fetchurl, lib }:
-
-stdenv.mkDerivation rec {
-  pname = "python37-docs-text";
-  version = "3.7.2";
-
-  src = fetchurl {
-    url = "http://docs.python.org/ftp/python/doc/${version}/python-${version}-docs-text.tar.bz2";
-    sha256 = "0h50rlr8jclwfxa106b42q2vn2ynp219c4zsy5qz65n5m3b7y1g2";
-  };
-  installPhase = ''
-    mkdir -p $out/share/doc/python37
-    cp -R ./ $out/share/doc/python37/text
-  '';
-  meta = {
-    maintainers = [ ];
-  };
-}
