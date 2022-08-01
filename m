From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/68] ocaml-packages: remove duplication
Date: Mon, 01 Aug 2022 01:27:05 +0000
Message-ID: <184394.patch.f05a96379972@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/f05a9637997241764205f24c5e19a67e9c53f9df
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/ocaml-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 7ec5f4fdb9ad..0c1e79c4c396 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1446,8 +1446,6 @@ let
 
     theora = callPackage ../development/ocaml-modules/theora { };
 
-    tezos-base58 = callPackage ../development/ocaml-modules/tezos-base58 { };
-
     toml = callPackage ../development/ocaml-modules/toml { };
 
     topkg = callPackage ../development/ocaml-modules/topkg { };
