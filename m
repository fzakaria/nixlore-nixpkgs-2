From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/33] haskell-modules/configuration-ghc-*.nix: Remove trailing whitespaces
Date: Wed, 28 Dec 2022 16:49:34 +0000
Message-ID: <208126.patch.8c4865a95027@nixpkgs.nixlore.dev>
In-Reply-To: <208126@nixpkgs.nixlore.dev>
References: <208126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208126/commits/8c4865a95027b539124a40dc1b7f2969360d81a3
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix | 2 +-
 pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
index 38782b0a62a1..c1f24e49e4d7 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.10.x.nix
@@ -179,7 +179,7 @@ self: super: {
   # https://github.com/mrkkrp/megaparsec/pull/485#issuecomment-1250051823
   megaparsec = doJailbreak super.megaparsec;
 
-  retrie = dontCheck self.retrie_1_1_0_0; 
+  retrie = dontCheck self.retrie_1_1_0_0;
 
   # Later versions only support GHC >= 9.2
   ghc-exactprint = self.ghc-exactprint_0_6_4;
diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
index aac4e0f8801d..5748691dd400 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
@@ -181,7 +181,7 @@ self: super: {
   # Later versions only support GHC >= 9.2
   ghc-exactprint = self.ghc-exactprint_0_6_4;
 
-  retrie = dontCheck self.retrie_1_1_0_0; 
+  retrie = dontCheck self.retrie_1_1_0_0;
 
   apply-refact = self.apply-refact_0_9_3_0;
 
