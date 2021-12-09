From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ctypes: 0.18.0 -> 0.19.1
Date: Thu, 09 Dec 2021 07:28:46 +0000
Message-ID: <149797.patch.c1419f6d7e54@nixpkgs.nixlore.dev>
In-Reply-To: <149797@nixpkgs.nixlore.dev>
References: <149797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149797/commits/c1419f6d7e54173c7b28c2578e190242725ebbb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ctypes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ctypes/default.nix b/pkgs/development/ocaml-modules/ctypes/default.nix
index f8ccffcf217f..64f326f76a9d 100644
--- a/pkgs/development/ocaml-modules/ctypes/default.nix
+++ b/pkgs/development/ocaml-modules/ctypes/default.nix
@@ -6,11 +6,11 @@ else
 
 stdenv.mkDerivation rec {
   name = "ocaml${ocaml.version}-ctypes-${version}";
-  version = "0.18.0";
+  version = "0.19.1";
 
   src = fetchzip {
     url = "https://github.com/ocamllabs/ocaml-ctypes/archive/${version}.tar.gz";
-    sha256 = "03zrbnl16m67ls0yfhq7a4k4238x6x6b3m456g4dw2yqwc153vks";
+    sha256 = "sha256-2mB3gPn3wYljcm0RZGagvmZg/3F6WPqHWFnrZxBRIfY=";
   };
 
   nativeBuildInputs = [ pkg-config ];
