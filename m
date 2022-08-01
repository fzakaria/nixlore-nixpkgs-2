From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/68] ocamlPackages.opium: update to cmdliner_1_1
Date: Mon, 01 Aug 2022 01:26:38 +0000
Message-ID: <184394.patch.3d9a951c300c@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/3d9a951c300ca1792e79a54b1382ddaa8db27b1a
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/opium/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/opium/default.nix b/pkgs/development/ocaml-modules/opium/default.nix
index 5db3d1b4a241..6f9f19ec9559 100644
--- a/pkgs/development/ocaml-modules/opium/default.nix
+++ b/pkgs/development/ocaml-modules/opium/default.nix
@@ -3,7 +3,7 @@
 , ppx_sexp_conv
 , ppx_fields_conv
 
-, cmdliner
+, cmdliner_1_1
 , cohttp-lwt-unix
 , logs
 , magic-mime
@@ -27,6 +27,6 @@ buildDunePackage {
   ];
 
   propagatedBuildInputs = [
-    opium_kernel cmdliner cohttp-lwt-unix magic-mime logs stringext
+    opium_kernel cmdliner_1_1 cohttp-lwt-unix magic-mime logs stringext
   ];
 }
