From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ocamlPackages.tezos-base58: use Dune 3
Date: Fri, 24 Mar 2023 13:22:42 +0000
Message-ID: <222897.patch.ec0134632cec@nixpkgs.nixlore.dev>
In-Reply-To: <222897@nixpkgs.nixlore.dev>
References: <222897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222897/commits/ec0134632ceca175a3a9c1e2783512234abc5bba
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/tezos-base58/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/tezos-base58/default.nix b/pkgs/development/ocaml-modules/tezos-base58/default.nix
index 9a3079fc0e7f..1ed04a082d5b 100644
--- a/pkgs/development/ocaml-modules/tezos-base58/default.nix
+++ b/pkgs/development/ocaml-modules/tezos-base58/default.nix
@@ -12,6 +12,7 @@ buildDunePackage rec {
   };
 
   minimalOCamlVersion = "4.08";
+  duneVersion = "3";
 
   propagatedBuildInputs = [
     zarith digestif fmt
