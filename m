From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/68] ocamlPackages.kafka: update to cmdliner_1_1
Date: Mon, 01 Aug 2022 01:26:26 +0000
Message-ID: <184394.patch.1e388ccb697c@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/1e388ccb697c64683fc6f709a144f61b881c12b1
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/kafka/lwt.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/kafka/lwt.nix b/pkgs/development/ocaml-modules/kafka/lwt.nix
index a6cef66b2761..82e31eae828a 100644
--- a/pkgs/development/ocaml-modules/kafka/lwt.nix
+++ b/pkgs/development/ocaml-modules/kafka/lwt.nix
@@ -1,7 +1,7 @@
 { buildDunePackage
 , kafka
 , lwt
-, cmdliner
+, cmdliner_1_1
 }:
 
 buildDunePackage rec {
@@ -9,7 +9,7 @@ buildDunePackage rec {
 
   inherit (kafka) version useDune2 src;
 
-  buildInputs = [ cmdliner ];
+  buildInputs = [ cmdliner_1_1 ];
 
   propagatedBuildInputs = [ kafka lwt ];
 
