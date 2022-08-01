From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/68] ocamlPackages.mirage-block-ramdisk: update comment
Date: Mon, 01 Aug 2022 01:27:08 +0000
Message-ID: <184394.patch.31a7fd7d81e4@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/31a7fd7d81e47f16032644a976aec35ac210d8a8
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix b/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix
index 0a112e63aac8..802b05a4d59a 100644
--- a/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix
@@ -23,7 +23,7 @@ buildDunePackage rec {
     maintainers = with maintainers; [ ehmry ];
     # mirage-block-ramdisk uses an incompatable version of cstruct (<6.1.0) and
     # is only dependen on by other broken packages. No update has been pushed
-    # since 2022-07-06, so might be abandoned?
+    # since 2020-07-06, so might be abandoned?
     broken = true;
   };
 }
