From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] qwt*: update meta.license
Date: Sun, 06 Mar 2022 23:21:53 +0000
Message-ID: <163077.patch.0cfa6ce56475@nixpkgs.nixlore.dev>
In-Reply-To: <163077@nixpkgs.nixlore.dev>
References: <163077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163077/commits/0cfa6ce564750700c826228ee21d830d5c52d0f2
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Qwt license can be expressed with SPDX identifiersi as
LGPL-2.1-only WITH  Classpath-exception-2.0
---
 pkgs/development/libraries/qwt/6.nix       | 2 +-
 pkgs/development/libraries/qwt/6_qt4.nix   | 2 +-
 pkgs/development/libraries/qwt/default.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/qwt/6.nix b/pkgs/development/libraries/qwt/6.nix
index a9fa29ba4d4f..6ab59e84b255 100644
--- a/pkgs/development/libraries/qwt/6.nix
+++ b/pkgs/development/libraries/qwt/6.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     description = "Qt widgets for technical applications";
     homepage = "http://qwt.sourceforge.net/";
     # LGPL 2.1 plus a few exceptions (more liberal)
-    license = lib.licenses.qwt;
+    license = with licenses; [ lgpl21Only /* WITH */ qwt-exception ];
     platforms = platforms.unix;
     maintainers = [ maintainers.bjornfor ];
     branch = "6";
diff --git a/pkgs/development/libraries/qwt/6_qt4.nix b/pkgs/development/libraries/qwt/6_qt4.nix
index 021fa0ba57d4..ef9f143b8b3c 100644
--- a/pkgs/development/libraries/qwt/6_qt4.nix
+++ b/pkgs/development/libraries/qwt/6_qt4.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     description = "Qt widgets for technical applications";
     homepage = "http://qwt.sourceforge.net/";
     # LGPL 2.1 plus a few exceptions (more liberal)
-    license = lib.licenses.qwt;
+    license = with licenses; [ lgpl21Only /* WITH */ qwt-exception ];
     platforms = platforms.linux ++ platforms.darwin;
     maintainers = [ maintainers.bjornfor ];
     branch = "6";
diff --git a/pkgs/development/libraries/qwt/default.nix b/pkgs/development/libraries/qwt/default.nix
index a5dcfedb8491..eb02df1762b1 100644
--- a/pkgs/development/libraries/qwt/default.nix
+++ b/pkgs/development/libraries/qwt/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     description = "Qt widgets for technical applications";
     homepage = "http://qwt.sourceforge.net/";
     # LGPL 2.1 plus a few exceptions (more liberal)
-    license = lib.licenses.qwt;
+    license = with licenses; [ lgpl21Only /* WITH */ qwt-exception ];
     platforms = platforms.unix;
     maintainers = [ maintainers.bjornfor ];
   };
