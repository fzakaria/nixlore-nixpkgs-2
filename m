From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.io-page: 2.3.0 -> 2.4.0
Date: Thu, 24 Mar 2022 13:56:28 +0000
Message-ID: <165622.patch.af320c7bf0b5@nixpkgs.nixlore.dev>
In-Reply-To: <165622@nixpkgs.nixlore.dev>
References: <165622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165622/commits/af320c7bf0b5fe08b8b40c29a70335db3ab69425
X-GitHub-Login: StridBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/io-page/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/io-page/default.nix b/pkgs/development/ocaml-modules/io-page/default.nix
index 9685e27d0b8a..9335c1440dc1 100644
--- a/pkgs/development/ocaml-modules/io-page/default.nix
+++ b/pkgs/development/ocaml-modules/io-page/default.nix
@@ -2,14 +2,14 @@
 
 buildDunePackage rec {
   pname = "io-page";
-  version = "2.3.0";
+  version = "2.4.0";
 
   useDune2 = true;
   minimumOCamlVersion = "4.02.3";
 
   src = fetchurl {
     url = "https://github.com/mirage/${pname}/releases/download/v${version}/${pname}-v${version}.tbz";
-    sha256 = "1hx27pwf419hrhwaw9cphbnl8akz8yy73hqj49l15g2k7shah1cn";
+    sha256 = "sha256-gMr0AfnDifHM912TstgkI+Q0FxB1rAyb0Abfospt9EI=";
   };
 
   propagatedBuildInputs = [ cstruct bigarray-compat ];
