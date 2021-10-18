From: "Ellie Hermaszewska" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/26] haskell.packages.ghc901.autoapply: 0.4.1 -> 0.4.1.1
Date: Mon, 18 Oct 2021 14:55:18 +0000
Message-ID: <142094.patch.93c3be7bf9ce@nixpkgs.nixlore.dev>
In-Reply-To: <142094@nixpkgs.nixlore.dev>
References: <142094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142094/commits/93c3be7bf9ce0caf723cbd15c131c94304de67fb
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version works with ghc 9.0.1
---
 pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
index d5ab65caea71..bd0526e35f4c 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
@@ -76,6 +76,7 @@ self: super: {
   generic-lens-core = self.generic-lens-core_2_2_0_0;
   generic-lens = self.generic-lens_2_2_0_0;
   th-desugar = self.th-desugar_1_12;
+  autoapply = self.autoapply_0_4_1_1;
 
   # Doesn't allow Dhall 1.39.*
   weeder_2_3_0 = super.weeder_2_3_0.override {
