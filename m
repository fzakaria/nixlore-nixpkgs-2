From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] haskellPackages: Drop trailing whitespace
Date: Wed, 28 Jun 2023 17:49:01 +0000
Message-ID: <240387.patch.b00a29fdd626@nixpkgs.nixlore.dev>
In-Reply-To: <240387@nixpkgs.nixlore.dev>
References: <240387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240387/commits/b00a29fdd6265fc325f2227605b8d3ef6cdd5344
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d54e11f1d2f2..61f1fb77e2af 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1792,7 +1792,7 @@ self: super: {
   #
   # The unfortunate thing is that LTS-21 includes no possible build plan for
   # pandoc-cli, because pandoc-cli pandoc-lua-engine are not in LTS 21.
-  # To get pandoc-lua-engine building we need either to downgrade a ton 
+  # To get pandoc-lua-engine building we need either to downgrade a ton
   # of hslua-module-* packages from stackage or use pandoc 3.1 although
   # LTS contains pandoc 3.0.
   inherit (let
