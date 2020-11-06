From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/28] haskellPackages.hls-hlint-plugin: Fix build on hydra
Date: Fri, 06 Nov 2020 21:07:48 +0000
Message-ID: <103038.patch.bacdeffd804c@nixpkgs.nixlore.dev>
In-Reply-To: <103038@nixpkgs.nixlore.dev>
References: <103038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103038/commits/bacdeffd804c1da6700d2ab424cf2b74ca7e5355
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d1e05f502aa9..20f5357f78a8 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1470,6 +1470,7 @@ self: super: {
     hie-bios = dontCheck super.hie-bios_0_7_1;
     lsp-test = dontCheck super.lsp-test_0_11_0_7;
     hls-plugin-api = super.hls-plugin-api;
+    hls-hlint-plugin = super.hls-hlint-plugin;
     implicit-hie-cradle = super.implicit-hie-cradle;
     # the hls brittany is objectively better, because there hasn‘t been a
     # brittany release in a while and this version works with 8.10.
