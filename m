From: "samoht9277" <totobighouse@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] moved to version rc6
Date: Wed, 28 Jun 2023 19:38:08 +0000
Message-ID: <240400.patch.959e7bb15b1a@nixpkgs.nixlore.dev>
In-Reply-To: <240400@nixpkgs.nixlore.dev>
References: <240400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240400/commits/959e7bb15b1a4d01bded9455179fd3a94bdab1be
X-GitHub-Login: samoht9277
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/cairo-lang/derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/cairo-lang/derivation.nix b/pkgs/development/compilers/cairo-lang/derivation.nix
index e03b926c9b2e..cc19bce1ec11 100644
--- a/pkgs/development/compilers/cairo-lang/derivation.nix
+++ b/pkgs/development/compilers/cairo-lang/derivation.nix
@@ -3,7 +3,7 @@ with import <nixpkgs> {};
 
 stdenv.mkDerivation rec {
   pname = "cairo-lang";
-  version = "2.0.0-rc4";
+  version = "2.0.0-rc6";
 
   src = fetchurl {
     url = "https://github.com/starkware-libs/cairo/archive/refs/tags/v${version}.tar.gz";
