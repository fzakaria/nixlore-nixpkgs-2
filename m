From: "Andrew Valencik" <andrew.valencik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blender: 2.90.0 -> 2.90.1
Date: Mon, 28 Sep 2020 02:42:58 +0000
Message-ID: <98982.patch.075014385ed0@nixpkgs.nixlore.dev>
In-Reply-To: <98982@nixpkgs.nixlore.dev>
References: <98982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98982/commits/075014385ed0e04c4450a6c07768187b1717f506
X-GitHub-Login: valencik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/blender/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index 2a28a4edc4f5..17f0ffdb92cd 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -18,11 +18,11 @@ let python = python3Packages.python; in
 
 stdenv.mkDerivation rec {
   pname = "blender";
-  version = "2.90.0";
+  version = "2.90.1";
 
   src = fetchurl {
     url = "https://download.blender.org/source/${pname}-${version}.tar.xz";
-    sha256 = "08qkvgdfrqh4ljqw5m64bbki1dsfcs4xnwzq6829z3ddhiwrxw84";
+    sha256 = "169xcmm1zkvab14qdxggqc758xdkqs7r7imwi6yx2fl2djacr3g7";
   };
 
   patches = lib.optional stdenv.isDarwin ./darwin.patch;
