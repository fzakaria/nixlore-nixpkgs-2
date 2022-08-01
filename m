From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/68] ocamlPackages.ca-certs-nss: 3.74 -> 3.80
Date: Mon, 01 Aug 2022 01:26:11 +0000
Message-ID: <184394.patch.90f74748c6da@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/90f74748c6daa7f885a5d6f78dbbae6d2ed18732
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ca-certs-nss/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ca-certs-nss/default.nix b/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
index 9c71ca476c96..bd01cd5054fd 100644
--- a/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
+++ b/pkgs/development/ocaml-modules/ca-certs-nss/default.nix
@@ -8,19 +8,19 @@
 , fmt
 , bos
 , astring
-, cmdliner
+, cmdliner_1_1
 , alcotest
 }:
 
 buildDunePackage rec {
   pname = "ca-certs-nss";
-  version = "3.74";
+  version = "3.80";
 
   minimumOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/mirage/ca-certs-nss/releases/download/v${version}/ca-certs-nss-${version}.tbz";
-    sha256 = "c95f5b2e36a0564e6f65421e0e197d7cfe600d19eb492f8f27c4841cbe68b231";
+    sha256 = "1hdjsfk1hky43l0bxahj81l5dg8bzqdz1fw5n0jsmgm4dj09qqk5";
   };
 
   useDune2 = true;
@@ -36,7 +36,7 @@ buildDunePackage rec {
     fmt
     bos
     astring
-    cmdliner
+    cmdliner_1_1
   ];
 
   doCheck = true;
