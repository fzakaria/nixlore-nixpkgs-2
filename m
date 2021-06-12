From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/33] haskellPackages.wide-word: remove now unnecessary override
Date: Sat, 12 Jun 2021 17:49:47 +0000
Message-ID: <126693.patch.ee899c8c93bd@nixpkgs.nixlore.dev>
In-Reply-To: <126693@nixpkgs.nixlore.dev>
References: <126693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126693/commits/ee899c8c93bdac947037319ae11c7a9c184225f2
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4e0b42d301a9..8b2ea63d5e61 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1946,10 +1946,6 @@ EOT
   # https://github.com/HeinrichApfelmus/reactive-banana/issues/215
   reactive-banana = doJailbreak super.reactive-banana;
 
-  # Too strict version bounds on QuickCheck and semirings
-  # https://github.com/erikd/wide-word/issues/57
-  wide-word = doJailbreak super.wide-word;
-
   hackage-db_2_1_0 = doDistribute super.hackage-db_2_1_0;
 
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
