From: "superwhiskers" <whiskerdev@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] carp: buildDepends -> buildTools
Date: Wed, 17 Feb 2021 08:08:15 +0000
Message-ID: <113376.patch.f02ad51f9b84@nixpkgs.nixlore.dev>
In-Reply-To: <113376@nixpkgs.nixlore.dev>
References: <113376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113376/commits/f02ad51f9b84ff05e633eb9ed4030db7db31f555
X-GitHub-Login: superwhiskers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/carp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/carp/default.nix b/pkgs/development/compilers/carp/default.nix
index 9e86b2c68992..d83e70a703aa 100644
--- a/pkgs/development/compilers/carp/default.nix
+++ b/pkgs/development/compilers/carp/default.nix
@@ -12,7 +12,7 @@ haskellPackages.mkDerivation rec {
     sha256 = "sha256-nTSMY8bq0b/JvE/XQGDC4St2sqdni12E5WQU5FXnuCg=";
   };
 
-  buildDepends = [ makeWrapper ];
+  buildTools = [ makeWrapper ];
 
   executableHaskellDepends = with haskellPackages; [
     HUnit blaze-markup blaze-html split ansi-terminal cmark
