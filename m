From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/23] sgx-sdk: remove superfluous `nasm` input
Date: Sat, 04 Dec 2021 13:29:55 +0000
Message-ID: <148584.patch.89929bacab39@nixpkgs.nixlore.dev>
In-Reply-To: <148584@nixpkgs.nixlore.dev>
References: <148584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148584/commits/89929bacab3909b981ecd3ca1e23cd400e93d0ca
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sgx-sdk/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
index bc283e1a16b5..4771aa8796c1 100644
--- a/pkgs/os-specific/linux/sgx-sdk/default.nix
+++ b/pkgs/os-specific/linux/sgx-sdk/default.nix
@@ -59,7 +59,6 @@ stdenv.mkDerivation rec {
     cmake
     file
     git
-    nasm
     ncurses
     ocaml
     ocamlPackages.ocamlbuild
