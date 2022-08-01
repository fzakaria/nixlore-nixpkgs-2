From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/68] ocamlPackages.bisect_ppx: update cmdliner
Date: Mon, 01 Aug 2022 01:26:10 +0000
Message-ID: <184394.patch.486dfa1cd2f6@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/486dfa1cd2f60b01404121df3e4eb8337ea60f9a
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/bisect_ppx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/bisect_ppx/default.nix b/pkgs/development/ocaml-modules/bisect_ppx/default.nix
index fdfc61e73c34..f0c1aa9c9683 100644
--- a/pkgs/development/ocaml-modules/bisect_ppx/default.nix
+++ b/pkgs/development/ocaml-modules/bisect_ppx/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, buildDunePackage, cmdliner, ppxlib }:
+{ lib, fetchFromGitHub, buildDunePackage, cmdliner_1_1, ppxlib }:
 
 buildDunePackage rec {
   pname = "bisect_ppx";
@@ -15,7 +15,7 @@ buildDunePackage rec {
   useDune2 = true;
 
   buildInputs = [
-    cmdliner
+    cmdliner_1_1
     ppxlib
   ];
 
