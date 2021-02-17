From: "superwhiskers" <whiskerdev@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] carp: remove needless dependency
Date: Wed, 17 Feb 2021 08:08:14 +0000
Message-ID: <113376.patch.3297563a804f@nixpkgs.nixlore.dev>
In-Reply-To: <113376@nixpkgs.nixlore.dev>
References: <113376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113376/commits/3297563a804f8905137614f89d82470fcafabdba
X-GitHub-Login: superwhiskers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/carp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/carp/default.nix b/pkgs/development/compilers/carp/default.nix
index 766482eecd52..9e86b2c68992 100644
--- a/pkgs/development/compilers/carp/default.nix
+++ b/pkgs/development/compilers/carp/default.nix
@@ -15,7 +15,7 @@ haskellPackages.mkDerivation rec {
   buildDepends = [ makeWrapper ];
 
   executableHaskellDepends = with haskellPackages; [
-    HUnit blaze-markup blaze-html split cmdargs ansi-terminal cmark
+    HUnit blaze-markup blaze-html split ansi-terminal cmark
     edit-distance hashable open-browser optparse-applicative
   ];
 
