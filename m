From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/68] ocamlPackages: remove old cmdliner dependency
Date: Mon, 01 Aug 2022 01:26:19 +0000
Message-ID: <184394.patch.00263485fba7@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/00263485fba754c17863f6c335e3b5e4b27da1d2
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/dns/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/dns/default.nix b/pkgs/development/ocaml-modules/dns/default.nix
index bb51578b727a..3ff2c6891b3e 100644
--- a/pkgs/development/ocaml-modules/dns/default.nix
+++ b/pkgs/development/ocaml-modules/dns/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildDunePackage, fetchurl, alcotest, logs, fmt, cmdliner_1_1, cmdliner
+{ lib, buildDunePackage, fetchurl, alcotest, logs, fmt, cmdliner_1_1
 , cstruct, domain-name, duration, gmap, ipaddr, lru, metrics, ptime, base64, callPackage
 }:
 
