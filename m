From: "Hongchang Wu" <wuhc85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.csexp: 1.3.1 -> 1.3.2
Date: Wed, 23 Sep 2020 05:44:52 +0000
Message-ID: <98527.patch.55f7e47f5b7a@nixpkgs.nixlore.dev>
In-Reply-To: <98527@nixpkgs.nixlore.dev>
References: <98527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98527/commits/55f7e47f5b7acd16ce08587b08817138e25a1dd6
X-GitHub-Login: hongchangwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/csexp/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/csexp/default.nix b/pkgs/development/ocaml-modules/csexp/default.nix
index 512748907003..610de2cb8ada 100644
--- a/pkgs/development/ocaml-modules/csexp/default.nix
+++ b/pkgs/development/ocaml-modules/csexp/default.nix
@@ -2,15 +2,13 @@
 
 buildDunePackage rec {
   pname = "csexp";
-  version = "1.3.1";
-
-  useDune2 = true;
+  version = "1.3.2";
 
   minimumOCamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/ocaml-dune/csexp/releases/download/${version}/csexp-${version}.tbz";
-    sha256 = "0maihbqbqq9bwr0r1cv51r3m4hrkx9cf5wnxcz7rjgn13lcc9s49";
+    sha256 = "0jhwrxfjb0x31xj4g4b89fzw34sq19j0rq2hs2zyh1vz4xxl47zj";
   };
 
   postPatch = ''
