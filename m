From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/68] ocamlPackages.wayland: update to cmdliner_1_1
Date: Mon, 01 Aug 2022 01:26:48 +0000
Message-ID: <184394.patch.64ec36f5f7de@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/64ec36f5f7de436589b0c171da3708c87b801b81
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/wayland/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/wayland/default.nix b/pkgs/development/ocaml-modules/wayland/default.nix
index 12c385eac72c..630094c005af 100644
--- a/pkgs/development/ocaml-modules/wayland/default.nix
+++ b/pkgs/development/ocaml-modules/wayland/default.nix
@@ -6,7 +6,7 @@
 , logs
 , fmt
 , cstruct
-, cmdliner
+, cmdliner_1_1
 , alcotest-lwt
 }:
 
@@ -31,7 +31,7 @@ buildDunePackage rec {
   ];
 
   buildInputs = [
-    cmdliner
+    cmdliner_1_1
     xmlm
   ];
 
