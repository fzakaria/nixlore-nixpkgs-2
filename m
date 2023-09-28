From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fix typos
Date: Thu, 28 Sep 2023 16:59:23 +0000
Message-ID: <257861.patch.fdf85e35662b@nixpkgs.nixlore.dev>
In-Reply-To: <257861@nixpkgs.nixlore.dev>
References: <257861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257861/commits/fdf85e35662bfa228f435bc83024b7ab2122b4e7
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/stdenv.chapter.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 7b5f25151286..366c519751c0 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -995,9 +995,9 @@ If set to `true`, the standard environment will enable debug information in C/C+
 
 # Enable debug symbols for use with GDB
 
-To make GDB find debug information for the `socat` package and its dependencies, you can use the following shell.nix`:
+To make GDB find debug information for the `socat` package and its dependencies, you can use the following `shell.nix`:
 
-```.nix
+```nix
 let
   pkgs = import ./. {
     config = {};
