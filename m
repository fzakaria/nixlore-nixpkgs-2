From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/blockchains/polkadot/default.nix
Date: Sun, 22 Aug 2021 08:16:37 +0000
Message-ID: <135226.patch.81bfa2ac5f4b@nixpkgs.nixlore.dev>
In-Reply-To: <135226@nixpkgs.nixlore.dev>
References: <135226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135226/commits/81bfa2ac5f4bdefbdeeff665a3e8753b226de6d2
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/polkadot/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
index a1b9b52e60dc..656c5974bead 100644
--- a/pkgs/applications/blockchains/polkadot/default.nix
+++ b/pkgs/applications/blockchains/polkadot/default.nix
@@ -18,7 +18,6 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-WzsaUrqe7F4x+ShqG14kq78MTSWIxIMRa3pdr3RXrwk=";
 
-
   nativeBuildInputs = [ clang ];
 
   LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
