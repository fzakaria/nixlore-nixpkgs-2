From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.domain-local-await:_0.2.1_=E2=86=92_1?= =?utf-8?q?.0.0?=
Date: Thu, 17 Aug 2023 07:04:04 +0000
Message-ID: <249690.patch.0c99c06748b3@nixpkgs.nixlore.dev>
In-Reply-To: <249690@nixpkgs.nixlore.dev>
References: <249690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249690/commits/0c99c06748b31c64b3b159ac7e330cdac8b934ca
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/domain-local-await/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/domain-local-await/default.nix b/pkgs/development/ocaml-modules/domain-local-await/default.nix
index 7d8345ce80fe..e1f11a316766 100644
--- a/pkgs/development/ocaml-modules/domain-local-await/default.nix
+++ b/pkgs/development/ocaml-modules/domain-local-await/default.nix
@@ -8,14 +8,14 @@
 
 buildDunePackage rec {
   pname = "domain-local-await";
-  version = "0.2.1";
+  version = "1.0.0";
 
   minimalOCamlVersion = "5.0";
   duneVersion = "3";
 
   src = fetchurl {
     url = "https://github.com/ocaml-multicore/${pname}/releases/download/${version}/${pname}-${version}.tbz";
-    sha256 = "LQxshVpk9EnO2adGXBamF8Hw8CVTAzJ7W4yKIkSmLm4=";
+    sha256 = "KijWg0iTSdqbwkXd5Kr3/94urDm8QFSY2lMmGjUuxGo=";
   };
 
   propagatedBuildInputs = [
@@ -37,7 +37,7 @@ buildDunePackage rec {
     homepage = "https://github.com/ocaml-multicore/ocaml-${pname}";
     changelog = "https://github.com/ocaml-multicore/ocaml-${pname}/raw/v${version}/CHANGES.md";
     description = "A scheduler independent blocking mechanism";
-    license = with lib.licenses; [ bsd0 ];
+    license = with lib.licenses; [ isc ];
     maintainers = with lib.maintainers; [ toastal ];
   };
 }
