From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] graalvmCEPackages.graalvm11-ce-full: fix llvm-installable-svm version
Date: Mon, 13 Feb 2023 21:37:39 +0000
Message-ID: <216228.patch.3e5d655f0f33@nixpkgs.nixlore.dev>
In-Reply-To: <216228@nixpkgs.nixlore.dev>
References: <216228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216228/commits/3e5d655f0f3305dfac6d397734fcfd74e5482573
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/graalvm/community-edition/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
index 7956b701893e..0654dc89c20a 100644
--- a/pkgs/development/compilers/graalvm/community-edition/default.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/default.nix
@@ -34,7 +34,7 @@ rec {
   # Mostly available for testing, not to be exposed at the top level
   graalvm11-ce-full = graalvm11-ce.override {
     products = [
-      llvm-installable-svm-java17
+      llvm-installable-svm-java11
       native-image-installable-svm-java11
       python-installable-svm-java11
       ruby-installable-svm-java11
