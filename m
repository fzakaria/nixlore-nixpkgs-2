From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] haskellPackages.aeson: re-enable tests
Date: Fri, 18 Feb 2022 17:24:50 +0000
Message-ID: <160733.patch.bac88bf4db40@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733/commits/bac88bf4db40ba49a4eafe167d7ab7e2e4c3bd43
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index cce3b04514ac..139fd6af3608 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1506,9 +1506,6 @@ self: super: {
 
   data-tree-print = doJailbreak super.data-tree-print;
 
-  # 2020-11-15: aeson 1.5.4.1 needs to new quickcheck-instances for testing
-  aeson = dontCheck super.aeson;
-
   # 2020-11-15: nettle tests are pre MonadFail change
   # https://github.com/stbuehler/haskell-nettle/issues/10
   nettle = dontCheck super.nettle;
