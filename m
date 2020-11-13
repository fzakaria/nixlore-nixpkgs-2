From: "Malte Brandy" <malte.brandy@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/43] haskellPackages.git-fls: Remove obsolete jailbreak
Date: Fri, 13 Nov 2020 21:09:21 +0000
Message-ID: <103740.patch.691b181fc072@nixpkgs.nixlore.dev>
In-Reply-To: <103740@nixpkgs.nixlore.dev>
References: <103740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103740/commits/691b181fc072c14320e56511d01e0159dd4ff6e0
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2c48fe8cc78b..985487f40afb 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1438,10 +1438,6 @@ self: super: {
   # 2020-11-17: persistent-test is ahead of the persistent version in stack
   persistent-sqlite = dontCheck super.persistent-sqlite;
 
-  # 2020-11-19: hasn‘t bumped aeson bound
-  # https://git-annex.branchable.com/bugs/aeson_bound_can_be_bumped_to___60___1.6
-  git-lfs = doJailbreak super.git-lfs;
-
   # The tests for semver-range need to be updated for the MonadFail change in
   # ghc-8.8:
   # https://github.com/adnelson/semver-range/issues/15
