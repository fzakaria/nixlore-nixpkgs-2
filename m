From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.hyper-extra: remove unnecessary override
Date: Tue, 11 May 2021 10:17:25 +0000
Message-ID: <122564.patch.aeec72f7aeaf@nixpkgs.nixlore.dev>
In-Reply-To: <122564@nixpkgs.nixlore.dev>
References: <122564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122564/commits/aeec72f7aeaf0797394b913533246eefb6ba7b1d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7668d854bb25..fb0f3c30675c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1783,10 +1783,6 @@ self: super: {
   ihaskell-display = doJailbreak super.ihaskell-display;
   ihaskell-basic = doJailbreak super.ihaskell-basic;
 
-  # too strict bounds on QuickCheck
-  # https://github.com/HeinrichApfelmus/hyper-haskell/issues/42
-  hyper-extra = doJailbreak super.hyper-extra;
-
   # Fixes too strict version bounds on regex libraries
   # Presumably to be removed at the next release
   yi-language = appendPatch super.yi-language (pkgs.fetchpatch {
