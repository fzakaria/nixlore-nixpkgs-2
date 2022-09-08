From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/rust/cargo-espflash/default.nix
Date: Thu, 08 Sep 2022 06:45:35 +0000
Message-ID: <190265.patch.00639907537d@nixpkgs.nixlore.dev>
In-Reply-To: <190265@nixpkgs.nixlore.dev>
References: <190265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190265/commits/00639907537d1c66b0f282905d6749ffcfacf36e
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-espflash/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/cargo-espflash/default.nix b/pkgs/development/tools/rust/cargo-espflash/default.nix
index cb2a5333e62b..cd9e85c06697 100644
--- a/pkgs/development/tools/rust/cargo-espflash/default.nix
+++ b/pkgs/development/tools/rust/cargo-espflash/default.nix
@@ -1,4 +1,4 @@
-{ lib, rustPlatform, fetchFromGitHub, pkg-config, udev, stdenv }:
+{ lib, rustPlatform, fetchFromGitHub, pkg-config, udev }:
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-espflash";
