From: =?utf-8?q?Alejandro_S=C3=A1nchez_Medina?= <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Update example doc/stdenv/stdenv.chapter.md
Date: Thu, 28 Sep 2023 16:59:19 +0000
Message-ID: <257861.patch.cacd1e836d0c@nixpkgs.nixlore.dev>
In-Reply-To: <257861@nixpkgs.nixlore.dev>
References: <257861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257861/commits/cacd1e836d0c6703be2ea08e2ac831be11e597ed
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Valentin Gagarin <valentin.gagarin@tweag.io>
---
 doc/stdenv/stdenv.chapter.md | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index b76d4be709bd..30f719a599cc 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1008,11 +1008,11 @@ let
 
   myDebugInfoDirs = pkgs.symlinkJoin {
     name = "myDebugInfoDirs";
-    paths = [
-      pkgs.glibc.debug
-      pkgs.ncurses.debug
-      pkgs.openssl.debug
-      pkgs.readline.debug
+    paths = with pkgs; [
+      glibc.debug
+      ncurses.debug
+      openssl.debug
+      readline.debug
     ];
   };
 in
