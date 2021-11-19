From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] ghc: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:18 +0000
Message-ID: <146601.patch.6375cd415696@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/6375cd4156967d7e4d04237820c74fcaea3afded
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/development/compilers/ghc/gcc-clang-wrapper.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/ghc/gcc-clang-wrapper.sh b/pkgs/development/compilers/ghc/gcc-clang-wrapper.sh
index 45af982c2973..27621aa6472c 100755
--- a/pkgs/development/compilers/ghc/gcc-clang-wrapper.sh
+++ b/pkgs/development/compilers/ghc/gcc-clang-wrapper.sh
@@ -1,4 +1,5 @@
 #!@shell@
+# shellcheck shell=bash
 
 inPreprocessorMode () {
     hasE=0
