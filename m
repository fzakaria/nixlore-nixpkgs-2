From: "Payas Relekar" <relekarpayas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] carp: 0.5.0 -> 0.5.3
Date: Sun, 24 Oct 2021 05:44:44 +0000
Message-ID: <142712.patch.483fc795203f@nixpkgs.nixlore.dev>
In-Reply-To: <142712@nixpkgs.nixlore.dev>
References: <142712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142712/commits/483fc795203fdfdb2630008b4853c4faa36bb901
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/carp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/carp/default.nix b/pkgs/development/compilers/carp/default.nix
index d83e70a703aa..202a61085d9c 100644
--- a/pkgs/development/compilers/carp/default.nix
+++ b/pkgs/development/compilers/carp/default.nix
@@ -3,13 +3,13 @@
 haskellPackages.mkDerivation rec {
 
   pname = "carp";
-  version = "0.5.0";
+  version = "0.5.3";
 
   src = fetchFromGitHub {
     owner = "carp-lang";
     repo = "Carp";
     rev = "v${version}";
-    sha256 = "sha256-nTSMY8bq0b/JvE/XQGDC4St2sqdni12E5WQU5FXnuCg=";
+    sha256 = "sha256-qSDAXXcoK3Bs2uwK/1G2aVtvAIl4Hdxu05iIGMGYPiM=";
   };
 
   buildTools = [ makeWrapper ];
