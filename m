From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/33] haskell.packages.ghc944: Fix ghc-lib attrs
Date: Wed, 28 Dec 2022 16:49:25 +0000
Message-ID: <208126.patch.31cbc81000e1@nixpkgs.nixlore.dev>
In-Reply-To: <208126@nixpkgs.nixlore.dev>
References: <208126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208126/commits/31cbc81000e177d57025c35e4bc4eb023d02f52f
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Monkey see, monkey do.
---
 pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index 80220b84cf45..f2f18ba669b8 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -86,8 +86,8 @@ in {
   dec = doJailbreak super.dec;
   ed25519 = doJailbreak super.ed25519;
   ghc-byteorder = doJailbreak super.ghc-byteorder;
-  ghc-lib = doDistribute self.ghc-lib_9_4_3_20221104;
-  ghc-lib-parser = doDistribute self.ghc-lib-parser_9_4_3_20221104;
+  ghc-lib = doDistribute self.ghc-lib-parser_9_4_4_20221225;
+  ghc-lib-parser = doDistribute self.ghc-lib-parser_9_4_4_20221225;
   ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_4_0_0;
   hackage-security = doJailbreak super.hackage-security;
   hashable-time = doJailbreak super.hashable-time;
