From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.fiat-p256: 0.2.1 -> 0.2.3
Date: Thu, 24 Mar 2022 13:51:46 +0000
Message-ID: <165619.patch.cd3c98198591@nixpkgs.nixlore.dev>
In-Reply-To: <165619@nixpkgs.nixlore.dev>
References: <165619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165619/commits/cd3c98198591f7a5f6a15df0eb9d9c6825f89b5e
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/fiat-p256/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/fiat-p256/default.nix b/pkgs/development/ocaml-modules/fiat-p256/default.nix
index c979fe682d3e..cf81bb834b65 100644
--- a/pkgs/development/ocaml-modules/fiat-p256/default.nix
+++ b/pkgs/development/ocaml-modules/fiat-p256/default.nix
@@ -4,12 +4,12 @@
 
 buildDunePackage rec {
   pname = "fiat-p256";
-  version = "0.2.1";
+  version = "0.2.3";
   useDune2 = true;
 
   src = fetchurl {
     url = "https://github.com/mirage/fiat/releases/download/v${version}/${pname}-v${version}.tbz";
-    sha256 = "0086h9qkvnqfm8acrxqbki54z619nj73x7f0d01v5vg2naznx7w9";
+    sha256 = "sha256-wg0bE5X1mxEcpqdcVbTt+4ZCFdr3SEkQvInClTR0sOA=";
   };
 
   # Make tests compatible with alcotest 1.4.0
