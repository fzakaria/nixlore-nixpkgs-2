From: "Stijn DW" <nixdev@rinsa.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdcc: 4.0.0 -> 4.1.0
Date: Sat, 17 Apr 2021 12:14:44 +0000
Message-ID: <119701.patch.65bb97ee72bf@nixpkgs.nixlore.dev>
In-Reply-To: <119701@nixpkgs.nixlore.dev>
References: <119701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119701/commits/65bb97ee72bf9d0b19f5ee2895389cc0ced441b5
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sdcc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/sdcc/default.nix b/pkgs/development/compilers/sdcc/default.nix
index 500c0b4d3951..0506cf21ec3d 100644
--- a/pkgs/development/compilers/sdcc/default.nix
+++ b/pkgs/development/compilers/sdcc/default.nix
@@ -10,11 +10,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "sdcc";
-  version = "4.0.0";
+  version = "4.1.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/sdcc/sdcc-src-${version}.tar.bz2";
-    sha256 = "042fxw5mnsfhpc0z9lxfsw88kdkm32pwrxacp88kj2n2dy0814a8";
+    sha256 = "0gskzli17ghnn5qllvn4d56qf9bvvclqjh63nnj63p52smvggvc1";
   };
 
   buildInputs = [ autoconf bison boost flex gputils texinfo zlib ];
