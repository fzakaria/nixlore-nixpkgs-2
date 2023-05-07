From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] open-watcom-v2-unwrapped: unstable-2023-03-20 -> unstable-2023-05-07
Date: Sun, 07 May 2023 16:14:15 +0000
Message-ID: <230544.patch.d93b1a91f35f@nixpkgs.nixlore.dev>
In-Reply-To: <230544@nixpkgs.nixlore.dev>
References: <230544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230544/commits/d93b1a91f35ffb9294f1dfd2062d25d69d6a1419
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/open-watcom/v2.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/open-watcom/v2.nix b/pkgs/development/compilers/open-watcom/v2.nix
index 68961350e3ae..5d3e546ed15f 100644
--- a/pkgs/development/compilers/open-watcom/v2.nix
+++ b/pkgs/development/compilers/open-watcom/v2.nix
@@ -13,13 +13,13 @@
 stdenv.mkDerivation rec {
   pname = "${passthru.prettyName}-unwrapped";
   # nixpkgs-update: no auto update
-  version = "unstable-2023-03-20";
+  version = "unstable-2023-05-07";
 
   src = fetchFromGitHub {
     owner = "open-watcom";
     repo = "open-watcom-v2";
-    rev = "d9181a345b9301a64380eb40d78c74c197a3fa1e";
-    sha256 = "sha256-2kT4OZJk6m6Z/XN2q17jXJPgAG4nD2U1+J5CZl4+tAs=";
+    rev = "0b95c7a41b16ff75fcba1c995428fa8f246caaa4";
+    sha256 = "sha256-t97eNoLcfx9mbCYP4+raMMzLFaCqbOvJIh1n2WPv/Jg=";
   };
 
   postPatch = ''
