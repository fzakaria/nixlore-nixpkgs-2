From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/87] haskellPackages.hyahtzee: un-mark as broken
Date: Mon, 03 May 2021 21:38:46 +0000
Message-ID: <121627.patch.ee30de13b773@nixpkgs.nixlore.dev>
In-Reply-To: <121627@nixpkgs.nixlore.dev>
References: <121627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121627/commits/ee30de13b7730342a2bfe720c5877b6abf361172
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release 0.5 un-broke the package.
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index aa880f69ecb5..b0a366dc5ed9 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -7090,7 +7090,6 @@ broken-packages:
   - hxt-pickle-utils
   - hxthelper
   - hxweb
-  - hyahtzee
   - hyakko
   - hybrid
   - hydra-hs
