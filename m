From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] graalvm*-ce-full: improve comment about it
Date: Mon, 13 Feb 2023 21:37:38 +0000
Message-ID: <216228.patch.c9d481f3caa6@nixpkgs.nixlore.dev>
In-Reply-To: <216228@nixpkgs.nixlore.dev>
References: <216228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216228/commits/c9d481f3caa646e1131e254dd8ad8919c17b7611
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/graalvm/community-edition/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
index 1de27fc0d50b..7956b701893e 100644
--- a/pkgs/development/compilers/graalvm/community-edition/default.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/default.nix
@@ -31,7 +31,7 @@ rec {
     products = [ native-image-installable-svm-java11 ];
   };
 
-  # Mostly available for testing, do not expose in all-packages
+  # Mostly available for testing, not to be exposed at the top level
   graalvm11-ce-full = graalvm11-ce.override {
     products = [
       llvm-installable-svm-java17
@@ -81,7 +81,7 @@ rec {
     products = [ native-image-installable-svm-java17 ];
   };
 
-  # Mostly available for testing, do not expose in all-packages
+  # Mostly available for testing, not to be exposed at the top level
   graalvm17-ce-full = graalvm17-ce.override {
     products = [
       llvm-installable-svm-java17
