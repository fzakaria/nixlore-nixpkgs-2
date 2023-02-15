From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] graalvmCEPackages: remove unnecessary inputs
Date: Wed, 15 Feb 2023 21:56:19 +0000
Message-ID: <216532.patch.76e8420cf80b@nixpkgs.nixlore.dev>
In-Reply-To: <216532@nixpkgs.nixlore.dev>
References: <216532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216532/commits/76e8420cf80b1214450d43ec1b5aac91975f356a
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/graalvm/community-edition/js-installable-svm.nix | 1 -
 .../graalvm/community-edition/ruby-installable-svm.nix         | 3 +--
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/js-installable-svm.nix b/pkgs/development/compilers/graalvm/community-edition/js-installable-svm.nix
index 0ab20c0e1dfe..45cf50e90fee 100644
--- a/pkgs/development/compilers/graalvm/community-edition/js-installable-svm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/js-installable-svm.nix
@@ -1,6 +1,5 @@
 { lib
 , stdenv
-, graalvm-ce
 , graalvmCEPackages
 , javaVersion
 , src
diff --git a/pkgs/development/compilers/graalvm/community-edition/ruby-installable-svm.nix b/pkgs/development/compilers/graalvm/community-edition/ruby-installable-svm.nix
index a5c8f718b278..30d0739b4b1d 100644
--- a/pkgs/development/compilers/graalvm/community-edition/ruby-installable-svm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/ruby-installable-svm.nix
@@ -1,12 +1,11 @@
 { lib
 , stdenv
 , graalvmCEPackages
+, llvm-installable-svm
 , openssl
 , javaVersion
-, musl
 , src
 , version
-, llvm-installable-svm
 }:
 
 graalvmCEPackages.buildGraalvmProduct rec {
