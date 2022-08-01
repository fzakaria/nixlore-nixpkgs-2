From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.yojson: 1.7.0 -> 2.0.1
Date: Mon, 01 Aug 2022 04:18:51 +0000
Message-ID: <184431.patch.1216b9f6a18a@nixpkgs.nixlore.dev>
In-Reply-To: <184431@nixpkgs.nixlore.dev>
References: <184431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184431/commits/1216b9f6a18a1b4a58bb0ed4fff2e7060cb7d6a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/yojson/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/yojson/default.nix b/pkgs/development/ocaml-modules/yojson/default.nix
index 03b01c437766..8386113cf21e 100644
--- a/pkgs/development/ocaml-modules/yojson/default.nix
+++ b/pkgs/development/ocaml-modules/yojson/default.nix
@@ -2,12 +2,12 @@
 
 buildDunePackage rec {
   pname = "yojson";
-  version = "1.7.0";
+  version = "2.0.1";
   useDune2 = true;
 
   src = fetchurl {
     url = "https://github.com/ocaml-community/yojson/releases/download/${version}/yojson-${version}.tbz";
-    sha256 = "1iich6323npvvs8r50lkr4pxxqm9mf6w67cnid7jg1j1g5gwcvv5";
+    sha256 = "sha256-i8i8cipKlGVqWDlPF/n4pAYmc0Orh9dyAtuTBYSgyDY=";
   };
 
   nativeBuildInputs = [ cppo ];
