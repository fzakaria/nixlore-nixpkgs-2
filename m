From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] sgx-sdk: remove superfluous `ncurses` input
Date: Sat, 04 Dec 2021 13:30:11 +0000
Message-ID: <148584.patch.8a713779ee57@nixpkgs.nixlore.dev>
In-Reply-To: <148584@nixpkgs.nixlore.dev>
References: <148584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148584/commits/8a713779ee57877504e67f03d92905d3107e349d
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sgx-sdk/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
index 611a402e66f9..7d5c7e3c8f0b 100644
--- a/pkgs/os-specific/linux/sgx-sdk/default.nix
+++ b/pkgs/os-specific/linux/sgx-sdk/default.nix
@@ -12,7 +12,6 @@
 , git
 , libtool
 , nasm
-, ncurses
 , ocaml
 , ocamlPackages
 , openssl
@@ -83,7 +82,6 @@ stdenv.mkDerivation rec {
     cmake
     file
     git
-    ncurses
     ocaml
     ocamlPackages.ocamlbuild
     perl
