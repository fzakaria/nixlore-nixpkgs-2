From: "Daniel Firth" <dan.firth@homotopic.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] neko: 2.2.0 -> v2-3-0
Date: Sun, 14 Mar 2021 11:11:10 +0000
Message-ID: <116302.patch.f134f524b562@nixpkgs.nixlore.dev>
In-Reply-To: <116302@nixpkgs.nixlore.dev>
References: <116302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116302/commits/f134f524b5624bdec45e174b16935923830ed9cf
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/neko/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/neko/default.nix b/pkgs/development/compilers/neko/default.nix
index 8b157fb4ca00..73a016fd8863 100644
--- a/pkgs/development/compilers/neko/default.nix
+++ b/pkgs/development/compilers/neko/default.nix
@@ -4,11 +4,11 @@
 
 stdenv.mkDerivation rec {
   pname = "neko";
-  version = "2.2.0";
+  version = "v2-3-0";
 
   src = fetchurl {
-    url = "https://nekovm.org/media/neko-${version}-src.tar.gz";
-    sha256 = "1qv47zaa0vzhjlq5wb71627n7dbsxpc1gqpg0hsngjxnbnh1q46g";
+    url = "https://github.com/HaxeFoundation/neko/archive/${version}.tar.gz";
+    sha256 = "sha256-hQ5+MXva8k7WUu/v+JwcshOAyhnyDmiilshPa61O6ZU=";
   };
 
   nativeBuildInputs = [ cmake pkg-config git ];
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     description = "A high-level dynamically typed programming language";
     homepage = "https://nekovm.org";
     license = licenses.lgpl21;
-    maintainers = [ maintainers.marcweber ];
+    maintainers = [ maintainers.locallycompact ];
     platforms = platforms.linux ++ platforms.darwin;
   };
 }
