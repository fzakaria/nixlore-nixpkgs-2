From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/build-support/rust/build-rust-crate/default.nix
Date: Mon, 18 Sep 2023 14:02:14 +0000
Message-ID: <255900.patch.352ff3f22631@nixpkgs.nixlore.dev>
In-Reply-To: <255900@nixpkgs.nixlore.dev>
References: <255900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255900/commits/352ff3f22631470832d5ad1b197d4aeaa614058c
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/build-support/rust/build-rust-crate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index 47cc1e67dc8d..4e3e2045e8ec 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -354,7 +354,7 @@ crate_: lib.makeOverridable
       };
       dontStrip = !release;
 
-      # We need to preserve metadata in .rlib, which might get stripped on macOS. See #218712
+      # We need to preserve metadata in .rlib, which might get stripped on macOS. See https://github.com/NixOS/nixpkgs/issues/218712
       stripExclude = [ "*.rlib" ];
 
       installPhase = installCrate crateName metadata buildTests;
