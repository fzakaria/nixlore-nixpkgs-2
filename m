From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/43] haskell.packages.ghc901.th-abstraction: Fix eval error
Date: Fri, 13 Nov 2020 21:09:02 +0000
Message-ID: <103740.patch.878beaf507f3@nixpkgs.nixlore.dev>
In-Reply-To: <103740@nixpkgs.nixlore.dev>
References: <103740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103740/commits/878beaf507f3bb0db3b64955e9c33a57b1e028e5
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
index dad4fdd8b920..0471ca1b7601 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
@@ -72,7 +72,6 @@ self: super: {
   split = doJailbreak super.split;
   splitmix = self.splitmix_0_1_0_3;
   tar = doJailbreak super.tar;
-  th-abstraction = self.th-abstraction_0_4_0_0;
   time-compat = doJailbreak super.time-compat;
   vector = doJailbreak (dontCheck super.vector);
   zlib = doJailbreak super.zlib;
