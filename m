From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update pkgs/development/ocaml-modules/bls12-381/default.nix
Date: Wed, 07 Jul 2021 07:13:10 +0000
Message-ID: <129509.patch.a1cc453f8c09@nixpkgs.nixlore.dev>
In-Reply-To: <129509@nixpkgs.nixlore.dev>
References: <129509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129509/commits/a1cc453f8c093bc39d47b79aaa985aff59438e09
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Laporte <vbgl@users.noreply.github.com>
---
 pkgs/development/ocaml-modules/bls12-381/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/bls12-381/default.nix b/pkgs/development/ocaml-modules/bls12-381/default.nix
index b7e72a3dbd4b..08bb426d8abc 100644
--- a/pkgs/development/ocaml-modules/bls12-381/default.nix
+++ b/pkgs/development/ocaml-modules/bls12-381/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitLab, buildDunePackage, ff, zarith, ctypes, tezos-rust-libs, ocaml, alcotest }:
+{ lib, fetchFromGitLab, buildDunePackage, ff, zarith, ctypes, tezos-rust-libs, alcotest }:
 
 buildDunePackage rec {
   pname = "bls12-381";
