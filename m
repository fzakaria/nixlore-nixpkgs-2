From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.tzdata: 0.2.20211021.0 -> 0.2.20220315.0
Date: Thu, 17 Mar 2022 10:57:27 +0000
Message-ID: <164575.patch.1676b66e6d6f@nixpkgs.nixlore.dev>
In-Reply-To: <164575@nixpkgs.nixlore.dev>
References: <164575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164575/commits/1676b66e6d6f1c68e1b11195c527ea7825cadfe6
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 2e08662a9de5..1c00b3127167 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -285106,8 +285106,8 @@ self: {
      }:
      mkDerivation {
        pname = "tzdata";
-       version = "0.2.20211021.0";
-       sha256 = "0x1pqdlbhh8qhbbfpc01jlcamk2ihwxbs9m8kgm8abd9fk0bwa0a";
+       version = "0.2.20220315.0";
+       sha256 = "1x5lkbd0n0h0nyxr3a3ib1lxp1d862g805wkn2p92ry4pmj1yacb";
        enableSeparateDataOutput = true;
        libraryHaskellDepends = [
          base bytestring containers deepseq vector
