From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update pkgs/development/ocaml-modules/bls12-381/default.nix
Date: Wed, 07 Jul 2021 07:13:09 +0000
Message-ID: <129509.patch.7b6713859998@nixpkgs.nixlore.dev>
In-Reply-To: <129509@nixpkgs.nixlore.dev>
References: <129509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129509/commits/7b6713859998224e10d558ddf97f38ebdd3a0ff6
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Laporte <vbgl@users.noreply.github.com>
---
 pkgs/development/ocaml-modules/bls12-381/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/bls12-381/default.nix b/pkgs/development/ocaml-modules/bls12-381/default.nix
index 56c5e57b8f52..b7e72a3dbd4b 100644
--- a/pkgs/development/ocaml-modules/bls12-381/default.nix
+++ b/pkgs/development/ocaml-modules/bls12-381/default.nix
@@ -12,6 +12,7 @@ buildDunePackage rec {
   };
   useDune2 = true;
 
+  minimalOCamlVersion = "4.08";
   propagatedBuildInputs = [
     ff
     zarith
