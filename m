From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide/ocaml: rename the minimumOCamlVersion consistent
Date: Fri, 05 Nov 2021 11:46:27 +0000
Message-ID: <144736.patch.f661f6382d2e@nixpkgs.nixlore.dev>
In-Reply-To: <144736@nixpkgs.nixlore.dev>
References: <144736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144736/commits/f661f6382d2e9906fea6db6ce753228f1e0a1e4f
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/bin_prot/default.nix          | 2 +-
 pkgs/development/ocaml-modules/bistro/default.nix            | 2 +-
 pkgs/development/ocaml-modules/bls12-381/default.nix         | 2 +-
 pkgs/development/ocaml-modules/bls12-381/gen.nix             | 2 +-
 pkgs/development/ocaml-modules/cairo2/default.nix            | 2 +-
 pkgs/development/ocaml-modules/carton/default.nix            | 2 +-
 pkgs/development/ocaml-modules/coin/default.nix              | 2 +-
 pkgs/development/ocaml-modules/color/default.nix             | 2 +-
 pkgs/development/ocaml-modules/comparelib/default.nix        | 2 +-
 pkgs/development/ocaml-modules/cstruct/ppx.nix               | 2 +-
 pkgs/development/ocaml-modules/csv/lwt.nix                   | 5 +----
 pkgs/development/ocaml-modules/dolmen/default.nix            | 2 +-
 pkgs/development/ocaml-modules/dose3/default.nix             | 2 +-
 pkgs/development/ocaml-modules/faillib/default.nix           | 3 ++-
 pkgs/development/ocaml-modules/ff/pbt.nix                    | 2 +-
 pkgs/development/ocaml-modules/gluten/default.nix            | 2 +-
 pkgs/development/ocaml-modules/graphql_ppx/default.nix       | 2 +-
 pkgs/development/ocaml-modules/hacl-star/default.nix         | 2 +-
 pkgs/development/ocaml-modules/hacl-star/raw.nix             | 2 +-
 pkgs/development/ocaml-modules/herelib/default.nix           | 2 +-
 pkgs/development/ocaml-modules/hmap/default.nix              | 4 ++--
 pkgs/development/ocaml-modules/janestreet/bin_prot.nix       | 2 +-
 pkgs/development/ocaml-modules/janestreet/buildOcamlJane.nix | 4 ++--
 pkgs/development/ocaml-modules/janestreet/fieldslib.nix      | 2 +-
 pkgs/development/ocaml-modules/janestreet/js-build-tools.nix | 2 +-
 pkgs/development/ocaml-modules/janestreet/ppx-bench.nix      | 2 +-
 pkgs/development/ocaml-modules/janestreet/sexplib.nix        | 2 +-
 pkgs/development/ocaml-modules/janestreet/typerep.nix        | 2 +-
 pkgs/development/ocaml-modules/janestreet/variantslib.nix    | 2 +-
 .../development/ocaml-modules/json-data-encoding/default.nix | 2 +-
 pkgs/development/ocaml-modules/lambdasoup/default.nix        | 2 +-
 pkgs/development/ocaml-modules/lens/default.nix              | 2 +-
 pkgs/development/ocaml-modules/lustre-v6/default.nix         | 2 +-
 pkgs/development/ocaml-modules/lutils/default.nix            | 2 +-
 pkgs/development/ocaml-modules/lwt-exit/default.nix          | 2 +-
 pkgs/development/ocaml-modules/magic-mime/default.nix        | 2 +-
 .../ocaml-modules/ocaml-migrate-parsetree/2.x.nix            | 2 +-
 pkgs/development/ocaml-modules/ocamlgraph/default.nix        | 2 +-
 pkgs/development/ocaml-modules/ocsigen-server/default.nix    | 2 +-
 pkgs/development/ocaml-modules/otoml/default.nix             | 2 +-
 pkgs/development/ocaml-modules/pa_bench/default.nix          | 2 +-
 pkgs/development/ocaml-modules/parmap/default.nix            | 2 +-
 pkgs/development/ocaml-modules/pcre/default.nix              | 2 +-
 pkgs/development/ocaml-modules/pipebang/default.nix          | 2 +-
 pkgs/development/ocaml-modules/pp/default.nix                | 2 +-
 pkgs/development/ocaml-modules/ppx_deriving_yaml/default.nix | 2 +-
 pkgs/development/ocaml-modules/qcheck/core.nix               | 2 +-
 pkgs/development/ocaml-modules/rdbg/default.nix              | 2 +-
 pkgs/development/ocaml-modules/reason-native/pastel.nix      | 2 +-
 pkgs/development/ocaml-modules/resto/acl.nix                 | 2 +-
 pkgs/development/ocaml-modules/ringo/default.nix             | 2 +-
 pkgs/development/ocaml-modules/ringo/lwt.nix                 | 2 +-
 pkgs/development/ocaml-modules/routes/default.nix            | 2 +-
 .../development/ocaml-modules/secp256k1-internal/default.nix | 2 +-
 pkgs/development/ocaml-modules/tezos/protocol-compiler.nix   | 2 +-
 .../ocaml-modules/tezos/protocol-environment-packer.nix      | 2 +-
 pkgs/development/ocaml-modules/tezos/stdlib.nix              | 2 +-
 pkgs/development/ocaml-modules/torch/default.nix             | 2 +-
 pkgs/development/ocaml-modules/type_conv/112.01.01.nix       | 2 +-
 pkgs/development/ocaml-modules/typerep/default.nix           | 2 +-
 pkgs/development/ocaml-modules/uri/sexp.nix                  | 5 +----
 pkgs/development/ocaml-modules/variantslib/default.nix       | 2 +-
 62 files changed, 65 insertions(+), 70 deletions(-)

diff --git a/pkgs/development/ocaml-modules/bin_prot/default.nix b/pkgs/development/ocaml-modules/bin_prot/default.nix
index 50ef935aff6b..5bf1855c0117 100644
--- a/pkgs/development/ocaml-modules/bin_prot/default.nix
+++ b/pkgs/development/ocaml-modules/bin_prot/default.nix
@@ -8,7 +8,7 @@ buildOcaml rec {
   name = "bin_prot";
   version = "112.24.00";
 
-  minimumSupportedOcamlVersion = "4.00";
+  minimumOcamlVersion = "4.00";
 
   src = fetchurl {
     url = "https://github.com/janestreet/bin_prot/archive/${version}.tar.gz";
diff --git a/pkgs/development/ocaml-modules/bistro/default.nix b/pkgs/development/ocaml-modules/bistro/default.nix
index c63f3f796ae7..726172d077dc 100644
--- a/pkgs/development/ocaml-modules/bistro/default.nix
+++ b/pkgs/development/ocaml-modules/bistro/default.nix
@@ -36,7 +36,7 @@ buildDunePackage rec {
 
   propagatedBuildInputs = [ base64 bos core lwt_react ocamlgraph rresult tyxml ];
 
-  minimalOCamlVersion = "4.12";
+  minimumOcamlVersion = "4.12";
 
   meta = {
     inherit (src.meta) homepage;
diff --git a/pkgs/development/ocaml-modules/bls12-381/default.nix b/pkgs/development/ocaml-modules/bls12-381/default.nix
index e7426cf10e9d..5e2bd310a7a1 100644
--- a/pkgs/development/ocaml-modules/bls12-381/default.nix
+++ b/pkgs/development/ocaml-modules/bls12-381/default.nix
@@ -5,7 +5,7 @@ buildDunePackage rec {
 
   inherit (bls12-381-gen) version src useDune2 doCheck;
 
-  minimalOCamlVersion = "4.08";
+  minimumOcamlVersion = "4.08";
   propagatedBuildInputs = [
     ff-sig
     zarith
diff --git a/pkgs/development/ocaml-modules/bls12-381/gen.nix b/pkgs/development/ocaml-modules/bls12-381/gen.nix
index d7daba263c65..6bc1f8184433 100644
--- a/pkgs/development/ocaml-modules/bls12-381/gen.nix
+++ b/pkgs/development/ocaml-modules/bls12-381/gen.nix
@@ -12,7 +12,7 @@ buildDunePackage rec {
   };
   useDune2 = true;
 
-  minimalOCamlVersion = "4.08";
+  minimumOcamlVersion = "4.08";
 
   propagatedBuildInputs = [
     ff-sig
diff --git a/pkgs/development/ocaml-modules/cairo2/default.nix b/pkgs/development/ocaml-modules/cairo2/default.nix
index 0a9922f67885..8cf54c400859 100644
--- a/pkgs/development/ocaml-modules/cairo2/default.nix
+++ b/pkgs/development/ocaml-modules/cairo2/default.nix
@@ -9,7 +9,7 @@ buildDunePackage rec {
     sha256 = "sha256-a7P1kiVmIwT6Fhtwxs29ffgO4iexsulxUoc9cnJmEK4=";
   };
 
-  minimalOCamlVersion = "4.02";
+  minimumOcamlVersion = "4.02";
   useDune2 = true;
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/development/ocaml-modules/carton/default.nix b/pkgs/development/ocaml-modules/carton/default.nix
index 97e00dc71b62..b2fcb604e8d2 100644
--- a/pkgs/development/ocaml-modules/carton/default.nix
+++ b/pkgs/development/ocaml-modules/carton/default.nix
@@ -10,7 +10,7 @@ buildDunePackage rec {
   version = "0.4.3";
 
   useDune2 = true;
-  minimalOCamlVersion = "4.08";
+  minimumOcamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/mirage/ocaml-git/releases/download/${pname}-v${version}/${pname}-${pname}-v${version}.tbz";
diff --git a/pkgs/development/ocaml-modules/coin/default.nix b/pkgs/development/ocaml-modules/coin/default.nix
index f0697a9d880b..faa697dd4e2c 100644
--- a/pkgs/development/ocaml-modules/coin/default.nix
+++ b/pkgs/development/ocaml-modules/coin/default.nix
@@ -10,7 +10,7 @@
 buildDunePackage rec {
   pname = "coin";
   version = "0.1.3";
-  minimalOCamlVersion = "4.03";
+  minimumOcamlVersion = "4.03";
 
   src = fetchzip {
     url = "https://github.com/mirage/coin/releases/download/v${version}/coin-v${version}.tbz";
diff --git a/pkgs/development/ocaml-modules/color/default.nix b/pkgs/development/ocaml-modules/color/default.nix
index 84d2f11d8629..bd010bae61c2 100644
--- a/pkgs/development/ocaml-modules/color/default.nix
+++ b/pkgs/development/ocaml-modules/color/default.nix
@@ -9,7 +9,7 @@ buildDunePackage rec {
   version = "0.2.0";
 
   useDune2 = true;
-  minimalOCamlVersion = "4.05";
+  minimumOcamlVersion = "4.05";
 
   src = fetchurl {
     url = "https://github.com/anuragsoni/color/releases/download/${version}/color-${version}.tbz";
diff --git a/pkgs/development/ocaml-modules/comparelib/default.nix b/pkgs/development/ocaml-modules/comparelib/default.nix
index addba7a4b349..0a961def5f31 100644
--- a/pkgs/development/ocaml-modules/comparelib/default.nix
+++ b/pkgs/development/ocaml-modules/comparelib/default.nix
@@ -4,7 +4,7 @@ buildOcaml rec {
   name = "comparelib";
   version = "113.00.00";
 
-  minimumSupportedOcamlVersion = "4.00";
+  minimumOcamlVersion = "4.00";
 
   src = fetchurl {
     url = "https://github.com/janestreet/comparelib/archive/${version}.tar.gz";
diff --git a/pkgs/development/ocaml-modules/cstruct/ppx.nix b/pkgs/development/ocaml-modules/cstruct/ppx.nix
index 523a2c04f618..1e53fee4869c 100644
--- a/pkgs/development/ocaml-modules/cstruct/ppx.nix
+++ b/pkgs/development/ocaml-modules/cstruct/ppx.nix
@@ -10,7 +10,7 @@ buildDunePackage {
   pname = "ppx_cstruct";
   inherit (cstruct) version src useDune2 meta;
 
-  minimalOCamlVersion = "4.08";
+  minimumOcamlVersion = "4.08";
 
   propagatedBuildInputs = [ cstruct ppxlib sexplib stdlib-shims ];
 
diff --git a/pkgs/development/ocaml-modules/csv/lwt.nix b/pkgs/development/ocaml-modules/csv/lwt.nix
index b0f771209aa6..62af6b46b9ab 100644
--- a/pkgs/development/ocaml-modules/csv/lwt.nix
+++ b/pkgs/development/ocaml-modules/csv/lwt.nix
@@ -1,12 +1,9 @@
 { lib, buildDunePackage, ocaml, csv, ocaml_lwt }:
 
-if !lib.versionAtLeast ocaml.version "4.02"
-then throw "csv-lwt is not available for OCaml ${ocaml.version}"
-else
-
 buildDunePackage {
   pname = "csv-lwt";
   inherit (csv) src version useDune2 meta;
+  minimumOCamlVersion = "4.02";
 
   propagatedBuildInputs = [ csv ocaml_lwt ];
 
diff --git a/pkgs/development/ocaml-modules/dolmen/default.nix b/pkgs/development/ocaml-modules/dolmen/default.nix
index 56b87a4e971d..ace0c48885cf 100644
--- a/pkgs/development/ocaml-modules/dolmen/default.nix
+++ b/pkgs/development/ocaml-modules/dolmen/default.nix
@@ -9,7 +9,7 @@ buildDunePackage rec {
 
   useDune2 = true;
 
-  minimalOCamlVersion = "4.08";
+  minimumOcamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/Gbury/dolmen/releases/download/v${version}/dolmen-v${version}.tbz";
diff --git a/pkgs/development/ocaml-modules/dose3/default.nix b/pkgs/development/ocaml-modules/dose3/default.nix
index 733427cdb914..44e742d595f8 100644
--- a/pkgs/development/ocaml-modules/dose3/default.nix
+++ b/pkgs/development/ocaml-modules/dose3/default.nix
@@ -15,7 +15,7 @@ buildDunePackage rec {
     sha256 = "sha256-RFChY7VH2pVD4u5U1qng46h9aAv8I/3yXVaNmFDmKFI=";
   };
 
-  minimalOCamlVersion = "4.03";
+  minimumOcamlVersion = "4.03";
   useDune2 = true;
 
   buildInputs = [
diff --git a/pkgs/development/ocaml-modules/faillib/default.nix b/pkgs/development/ocaml-modules/faillib/default.nix
index 63040fadda5d..269d150b04da 100644
--- a/pkgs/development/ocaml-modules/faillib/default.nix
+++ b/pkgs/development/ocaml-modules/faillib/default.nix
@@ -5,10 +5,11 @@ then throw "faillib-111.17.00 is not available for OCaml ${ocaml.version}"
 else
 
 buildOcaml rec {
-  minimumSupportedOcamlVersion = "4.00";
   name = "faillib";
   version = "111.17.00";
 
+  minimumOcamlVersion = "4.00";
+
   src = fetchurl {
     url = "https://github.com/janestreet/faillib/archive/${version}.tar.gz";
     sha256 = "12dvaxkmgf7yzzvbadcyk1n17llgh6p8qr33867d21npaljy7l9v";
diff --git a/pkgs/development/ocaml-modules/ff/pbt.nix b/pkgs/development/ocaml-modules/ff/pbt.nix
index e0363160dd79..41796ec26122 100644
--- a/pkgs/development/ocaml-modules/ff/pbt.nix
+++ b/pkgs/development/ocaml-modules/ff/pbt.nix
@@ -4,7 +4,7 @@ buildDunePackage {
   pname = "ff-pbt";
   inherit (ff-sig) version src doCheck useDune2;
 
-  minimalOCamlVersion = "4.08";
+  minimumOcamlVersion = "4.08";
 
   checkInputs = [
     alcotest
diff --git a/pkgs/development/ocaml-modules/gluten/default.nix b/pkgs/development/ocaml-modules/gluten/default.nix
index fb6f85b10487..135820ecfdd3 100644
--- a/pkgs/development/ocaml-modules/gluten/default.nix
+++ b/pkgs/development/ocaml-modules/gluten/default.nix
@@ -14,7 +14,7 @@ buildDunePackage rec {
     sha256 = "1pl0mpcprz8hmaiv28p7w51qfcx7s76zdkak0vm5cazbjl38nc46";
   };
 
-  minimalOCamlVersion = "4.06";
+  minimumOcamlVersion = "4.06";
 
   useDune2 = true;
 
diff --git a/pkgs/development/ocaml-modules/graphql_ppx/default.nix b/pkgs/development/ocaml-modules/graphql_ppx/default.nix
index aa149d60e4d8..8faa9e30b3eb 100644
--- a/pkgs/development/ocaml-modules/graphql_ppx/default.nix
+++ b/pkgs/development/ocaml-modules/graphql_ppx/default.nix
@@ -6,7 +6,7 @@ buildDunePackage rec {
   pname = "graphql_ppx";
   version = "1.2.0";
 
-  minimalOCamlVersion = "4.08";
+  minimumOcamlVersion = "4.08";
 
   src = fetchFromGitHub {
     owner = "reasonml-community";
diff --git a/pkgs/development/ocaml-modules/hacl-star/default.nix b/pkgs/development/ocaml-modules/hacl-star/default.nix
index 8a29439c7a59..f5b8229fe8eb 100644
--- a/pkgs/development/ocaml-modules/hacl-star/default.nix
+++ b/pkgs/development/ocaml-modules/hacl-star/default.nix
@@ -3,7 +3,7 @@
 buildDunePackage {
   pname = "hacl-star";
 
-  inherit (hacl-star-raw) version src meta doCheck minimalOCamlVersion;
+  inherit (hacl-star-raw) version src meta doCheck minimumOcamlVersion;
 
   useDune2 = true;
 
diff --git a/pkgs/development/ocaml-modules/hacl-star/raw.nix b/pkgs/development/ocaml-modules/hacl-star/raw.nix
index aa787c9a91a0..70c433ec538b 100644
--- a/pkgs/development/ocaml-modules/hacl-star/raw.nix
+++ b/pkgs/development/ocaml-modules/hacl-star/raw.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   sourceRoot = "./source/raw";
 
-  minimalOCamlVersion = "4.05";
+  minimumOcamlVersion = "4.05";
 
   postPatch = ''
     patchShebangs ./
diff --git a/pkgs/development/ocaml-modules/herelib/default.nix b/pkgs/development/ocaml-modules/herelib/default.nix
index c5223637a158..6d8359749a3f 100644
--- a/pkgs/development/ocaml-modules/herelib/default.nix
+++ b/pkgs/development/ocaml-modules/herelib/default.nix
@@ -4,7 +4,7 @@ buildOcaml rec {
   version = "112.35.00";
   name = "herelib";
 
-  minimumSupportedOcamlVersion = "4.00";
+  minimumOcamlVersion = "4.00";
 
   src = fetchurl {
     url = "https://github.com/janestreet/herelib/archive/${version}.tar.gz";
diff --git a/pkgs/development/ocaml-modules/hmap/default.nix b/pkgs/development/ocaml-modules/hmap/default.nix
index 67622a8ef6a0..1bc0b8b4d82a 100644
--- a/pkgs/development/ocaml-modules/hmap/default.nix
+++ b/pkgs/development/ocaml-modules/hmap/default.nix
@@ -8,9 +8,9 @@
 }:
 
 let
-  minimumSupportedOcamlVersion = "4.02.0";
+  minimumOcamlVersion = "4.02.0";
 in
-assert lib.versionOlder minimumSupportedOcamlVersion ocaml.version;
+assert lib.versionOlder minimumOcamlVersion ocaml.version;
 
 stdenv.mkDerivation rec {
   pname = "hmap";
diff --git a/pkgs/development/ocaml-modules/janestreet/bin_prot.nix b/pkgs/development/ocaml-modules/janestreet/bin_prot.nix
index 5f3c2ab83ff4..0c41ae2f90a6 100644
--- a/pkgs/development/ocaml-modules/janestreet/bin_prot.nix
+++ b/pkgs/development/ocaml-modules/janestreet/bin_prot.nix
@@ -3,7 +3,7 @@
 buildOcamlJane {
   name = "bin_prot";
   version = "113.33.03";
-  minimumSupportedOcamlVersion = "4.02";
+  minimumOcamlVersion = "4.02";
   hash = "0jlarpfby755j0kikz6vnl1l6q0ga09b9zrlw6i84r22zchnqdsh";
 
   propagatedBuildInputs = [ type_conv ];
diff --git a/pkgs/development/ocaml-modules/janestreet/buildOcamlJane.nix b/pkgs/development/ocaml-modules/janestreet/buildOcamlJane.nix
index 62876e5eaf94..a623d8fc85c7 100644
--- a/pkgs/development/ocaml-modules/janestreet/buildOcamlJane.nix
+++ b/pkgs/development/ocaml-modules/janestreet/buildOcamlJane.nix
@@ -2,11 +2,11 @@
 
 { name, version ? "113.33.03", buildInputs ? [],
   hash ? "",
-  minimumSupportedOcamlVersion ? "4.02", ...
+  minimumOcamlVersion ? "4.02", ...
 }@args:
 
 buildOcaml (args // {
-  inherit name version minimumSupportedOcamlVersion;
+  inherit name version minimumOcamlVersion;
   src = fetchurl {
     url = "https://github.com/janestreet/${name}/archive/${version}.tar.gz";
     sha256 = hash;
diff --git a/pkgs/development/ocaml-modules/janestreet/fieldslib.nix b/pkgs/development/ocaml-modules/janestreet/fieldslib.nix
index 6ed34f2a28c6..9af9b0303e8f 100644
--- a/pkgs/development/ocaml-modules/janestreet/fieldslib.nix
+++ b/pkgs/development/ocaml-modules/janestreet/fieldslib.nix
@@ -4,7 +4,7 @@ buildOcamlJane {
   name = "fieldslib";
   version = "113.33.03";
 
-  minimumSupportedOcamlVersion = "4.02";
+  minimumOcamlVersion = "4.02";
 
   hash = "0mkbix32f8sq32q81hb10z2q31bw5f431jxv0jafbdrif0vr6xqd";
 
diff --git a/pkgs/development/ocaml-modules/janestreet/js-build-tools.nix b/pkgs/development/ocaml-modules/janestreet/js-build-tools.nix
index 2f68ee8230e7..8473a379b073 100644
--- a/pkgs/development/ocaml-modules/janestreet/js-build-tools.nix
+++ b/pkgs/development/ocaml-modules/janestreet/js-build-tools.nix
@@ -4,7 +4,7 @@ buildOcaml rec {
   name = "js-build-tools";
   version = "113.33.06";
 
-  minimumSupportedOcamlVersion = "4.02";
+  minimumOcamlVersion = "4.02";
 
   src = fetchurl {
     url = "https://github.com/janestreet/${name}/archive/${version}.tar.gz";
diff --git a/pkgs/development/ocaml-modules/janestreet/ppx-bench.nix b/pkgs/development/ocaml-modules/janestreet/ppx-bench.nix
index 2aa1b208d503..31e0fc539290 100644
--- a/pkgs/development/ocaml-modules/janestreet/ppx-bench.nix
+++ b/pkgs/development/ocaml-modules/janestreet/ppx-bench.nix
@@ -3,7 +3,7 @@
 
 buildOcamlJane {
   name = "ppx_bench";
-  minimumSupportedOcamlVersion = "4.02";
+  minimumOcamlVersion = "4.02";
   hash = "1l5jlwy1d1fqz70wa2fkf7izngp6nx3g4s9bmnd6ca4dx1x5bksk";
 
   hasSharedObjects = true;
diff --git a/pkgs/development/ocaml-modules/janestreet/sexplib.nix b/pkgs/development/ocaml-modules/janestreet/sexplib.nix
index b0b2ce3a451e..f411e43c06dd 100644
--- a/pkgs/development/ocaml-modules/janestreet/sexplib.nix
+++ b/pkgs/development/ocaml-modules/janestreet/sexplib.nix
@@ -1,7 +1,7 @@
 {lib, buildOcamlJane, type_conv}:
 
 buildOcamlJane {
-  minimumSupportedOcamlVersion = "4.02";
+  minimumOcamlVersion = "4.02";
   name = "sexplib";
   version = "113.33.03";
 
diff --git a/pkgs/development/ocaml-modules/janestreet/typerep.nix b/pkgs/development/ocaml-modules/janestreet/typerep.nix
index 41e845b362ea..e83e82930d5a 100644
--- a/pkgs/development/ocaml-modules/janestreet/typerep.nix
+++ b/pkgs/development/ocaml-modules/janestreet/typerep.nix
@@ -4,7 +4,7 @@ buildOcamlJane {
   name = "typerep";
   version = "113.33.03";
 
-  minimumSupportedOcamlVersion = "4.00";
+  minimumOcamlVersion = "4.00";
 
   hash = "1ss34nq20vfgx8hwi5sswpmn3my9lvrpdy5dkng746xchwi33ar7";
 
diff --git a/pkgs/development/ocaml-modules/janestreet/variantslib.nix b/pkgs/development/ocaml-modules/janestreet/variantslib.nix
index 053ab412f88d..f747c095e634 100644
--- a/pkgs/development/ocaml-modules/janestreet/variantslib.nix
+++ b/pkgs/development/ocaml-modules/janestreet/variantslib.nix
@@ -4,7 +4,7 @@ buildOcamlJane {
   name = "variantslib";
   version = "113.33.03";
 
-  minimumSupportedOcamlVersion = "4.00";
+  minimumOcamlVersion = "4.00";
 
   hash = "1hv0f75msrryxsl6wfnbmhc0n8kf7qxs5f82ry3b8ldb44s3wigp";
 
diff --git a/pkgs/development/ocaml-modules/json-data-encoding/default.nix b/pkgs/development/ocaml-modules/json-data-encoding/default.nix
index 69fbdb6ed1c8..a1f011b1e833 100644
--- a/pkgs/development/ocaml-modules/json-data-encoding/default.nix
+++ b/pkgs/development/ocaml-modules/json-data-encoding/default.nix
@@ -3,7 +3,7 @@
 buildDunePackage rec {
   pname = "json-data-encoding";
   version = "0.10";
-  minimalOCamlVersion = "4.10";
+  minimumOcamlVersion = "4.10";
   src = fetchFromGitLab {
     owner = "nomadic-labs";
     repo = "json-data-encoding";
diff --git a/pkgs/development/ocaml-modules/lambdasoup/default.nix b/pkgs/development/ocaml-modules/lambdasoup/default.nix
index d7d0028b2c15..09beacbf0a9c 100644
--- a/pkgs/development/ocaml-modules/lambdasoup/default.nix
+++ b/pkgs/development/ocaml-modules/lambdasoup/default.nix
@@ -4,7 +4,7 @@ buildDunePackage rec {
   pname = "lambdasoup";
   version = "0.7.3";
 
-  minimalOCamlVersion = "4.02";
+  minimumOcamlVersion = "4.02";
 
   useDune2 = true;
 
diff --git a/pkgs/development/ocaml-modules/lens/default.nix b/pkgs/development/ocaml-modules/lens/default.nix
index c9cd5572bc7f..105a94ce4f73 100644
--- a/pkgs/development/ocaml-modules/lens/default.nix
+++ b/pkgs/development/ocaml-modules/lens/default.nix
@@ -13,7 +13,7 @@ buildDunePackage rec {
     sha256 = "1k23n7pa945fk6nbaq6nlkag5kg97wsw045ghz4gqp8b9i2im3vn";
   };
 
-  minimalOCamlVersion = "4.10";
+  minimumOcamlVersion = "4.10";
   buildInputs = [ ppx_deriving ppxlib ];
 
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/lustre-v6/default.nix b/pkgs/development/ocaml-modules/lustre-v6/default.nix
index 34feaf85c3f3..f9274d4258c4 100644
--- a/pkgs/development/ocaml-modules/lustre-v6/default.nix
+++ b/pkgs/development/ocaml-modules/lustre-v6/default.nix
@@ -6,7 +6,7 @@ buildDunePackage rec {
 
   useDune2 = true;
 
-  minimalOCamlVersion = "4.05";
+  minimumOcamlVersion = "4.05";
 
   src = fetchurl {
     url = "http://www-verimag.imag.fr/DIST-TOOLS/SYNCHRONE/pool/lustre-v6.6.103.3.tgz";
diff --git a/pkgs/development/ocaml-modules/lutils/default.nix b/pkgs/development/ocaml-modules/lutils/default.nix
index 492a987dc9cc..4e75ba86a196 100644
--- a/pkgs/development/ocaml-modules/lutils/default.nix
+++ b/pkgs/development/ocaml-modules/lutils/default.nix
@@ -6,7 +6,7 @@ buildDunePackage rec {
 
   useDune2 = true;
 
-  minimalOCamlVersion = "4.02";
+  minimumOcamlVersion = "4.02";
 
   src = fetchurl {
     url = "http://www-verimag.imag.fr/DIST-TOOLS/SYNCHRONE/pool/lutils.1.51.2.tgz";
diff --git a/pkgs/development/ocaml-modules/lwt-exit/default.nix b/pkgs/development/ocaml-modules/lwt-exit/default.nix
index 34aadc8761fb..e51eb56fbf7a 100644
--- a/pkgs/development/ocaml-modules/lwt-exit/default.nix
+++ b/pkgs/development/ocaml-modules/lwt-exit/default.nix
@@ -17,7 +17,7 @@ buildDunePackage rec {
 
   useDune2 = true;
 
-  minimalOCamlVersion = "4.08";
+  minimumOcamlVersion = "4.08";
 
   propagatedBuildInputs = [
     lwt
diff --git a/pkgs/development/ocaml-modules/magic-mime/default.nix b/pkgs/development/ocaml-modules/magic-mime/default.nix
index 15628bcf26c1..6aae0a19e263 100644
--- a/pkgs/development/ocaml-modules/magic-mime/default.nix
+++ b/pkgs/development/ocaml-modules/magic-mime/default.nix
@@ -9,7 +9,7 @@ buildDunePackage rec {
     sha256 = "1xqjs8bba567yzrzgnr88j5ck97d36zw68zr9v29liya37k6rcvz";
   };
 
-  minimalOCamlVersion = "4.03";
+  minimumOcamlVersion = "4.03";
   useDune2 = true;
 
   meta = with lib; {
diff --git a/pkgs/development/ocaml-modules/ocaml-migrate-parsetree/2.x.nix b/pkgs/development/ocaml-modules/ocaml-migrate-parsetree/2.x.nix
index dab537df2219..a12c8252886e 100644
--- a/pkgs/development/ocaml-modules/ocaml-migrate-parsetree/2.x.nix
+++ b/pkgs/development/ocaml-modules/ocaml-migrate-parsetree/2.x.nix
@@ -6,7 +6,7 @@ buildDunePackage rec {
 
    useDune2 = true;
 
-   minimalOCamlVersion = "4.02";
+   minimumOcamlVersion = "4.02";
 
    src = fetchurl {
      url = "https://github.com/ocaml-ppx/${pname}/releases/download/v${version}/${pname}-v${version}.tbz";
diff --git a/pkgs/development/ocaml-modules/ocamlgraph/default.nix b/pkgs/development/ocaml-modules/ocamlgraph/default.nix
index 4c71246cf9cb..9f6f9ca19571 100644
--- a/pkgs/development/ocaml-modules/ocamlgraph/default.nix
+++ b/pkgs/development/ocaml-modules/ocamlgraph/default.nix
@@ -9,7 +9,7 @@ buildDunePackage rec {
     sha256 = "029692bvdz3hxpva9a2jg5w5381fkcw55ysdi8424lyyjxvjdzi0";
   };
 
-  minimalOCamlVersion = "4.03";
+  minimumOcamlVersion = "4.03";
   useDune2 = true;
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/ocaml-modules/ocsigen-server/default.nix b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
index 96a66874c759..5f96ec170522 100644
--- a/pkgs/development/ocaml-modules/ocsigen-server/default.nix
+++ b/pkgs/development/ocaml-modules/ocsigen-server/default.nix
@@ -21,7 +21,7 @@ buildDunePackage rec {
   pname = "ocsigenserver";
 
   useDune2 = true;
-  minimalOCamlVersion = "4.08";
+  minimumOcamlVersion = "4.08";
 
   src = fetchFromGitHub {
     owner = "ocsigen";
diff --git a/pkgs/development/ocaml-modules/otoml/default.nix b/pkgs/development/ocaml-modules/otoml/default.nix
index 17e8fc855ea0..3650b5faa0fd 100644
--- a/pkgs/development/ocaml-modules/otoml/default.nix
+++ b/pkgs/development/ocaml-modules/otoml/default.nix
@@ -10,7 +10,7 @@ buildDunePackage rec {
 
   useDune2 = true;
 
-  minimalOCamlVersion = "4.08";
+  minimumOcamlVersion = "4.08";
 
   src = fetchFromGitHub {
     owner = "dmbaturin";
diff --git a/pkgs/development/ocaml-modules/pa_bench/default.nix b/pkgs/development/ocaml-modules/pa_bench/default.nix
index e5f9ac52067d..02126a454c7d 100644
--- a/pkgs/development/ocaml-modules/pa_bench/default.nix
+++ b/pkgs/development/ocaml-modules/pa_bench/default.nix
@@ -4,7 +4,7 @@ buildOcaml rec {
   name = "pa_bench";
   version = "113.00.00";
 
-  minimumSupportedOcamlVersion = "4.00";
+  minimumOcamlVersion = "4.00";
 
   src = fetchurl {
     url = "https://github.com/janestreet/pa_bench/archive/${version}.tar.gz";
diff --git a/pkgs/development/ocaml-modules/parmap/default.nix b/pkgs/development/ocaml-modules/parmap/default.nix
index d79999087dd8..aa5d428008aa 100644
--- a/pkgs/development/ocaml-modules/parmap/default.nix
+++ b/pkgs/development/ocaml-modules/parmap/default.nix
@@ -9,7 +9,7 @@ buildDunePackage rec {
     sha256 = "1wg81slp453jci0gi0rzvdjx74110mlf1n5qpsmxic6fqsyz9d2v";
   };
 
-  minimalOCamlVersion = "4.03";
+  minimumOcamlVersion = "4.03";
   useDune2 = true;
 
   buildInputs = [
diff --git a/pkgs/development/ocaml-modules/pcre/default.nix b/pkgs/development/ocaml-modules/pcre/default.nix
index ea853c4648b1..768c7226bede 100644
--- a/pkgs/development/ocaml-modules/pcre/default.nix
+++ b/pkgs/development/ocaml-modules/pcre/default.nix
@@ -6,7 +6,7 @@ buildDunePackage rec {
 
   useDune2 = true;
 
-  minimalOCamlVersion = "4.08";
+  minimumOcamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/mmottl/pcre-ocaml/releases/download/${version}/pcre-${version}.tbz";
diff --git a/pkgs/development/ocaml-modules/pipebang/default.nix b/pkgs/development/ocaml-modules/pipebang/default.nix
index 36eb3fe54bbe..7803acf371af 100644
--- a/pkgs/development/ocaml-modules/pipebang/default.nix
+++ b/pkgs/development/ocaml-modules/pipebang/default.nix
@@ -4,7 +4,7 @@ buildOcaml rec {
   name = "pipebang";
   version = "113.00.00";
 
-  minimumSupportedOcamlVersion = "4.00";
+  minimumOcamlVersion = "4.00";
 
   src = fetchurl {
     url = "https://github.com/janestreet/pipebang/archive/${version}.tar.gz";
diff --git a/pkgs/development/ocaml-modules/pp/default.nix b/pkgs/development/ocaml-modules/pp/default.nix
index 70c509ec22ce..33134f7f250a 100644
--- a/pkgs/development/ocaml-modules/pp/default.nix
+++ b/pkgs/development/ocaml-modules/pp/default.nix
@@ -14,7 +14,7 @@ buildDunePackage rec {
   };
 
   useDune2 = true;
-  minimalOCamlVersion = "4.08";
+  minimumOcamlVersion = "4.08";
 
   checkInputs = [ ppx_expect ];
   doCheck = true;
diff --git a/pkgs/development/ocaml-modules/ppx_deriving_yaml/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_yaml/default.nix
index 0dfd8edd5736..e846315f6f15 100644
--- a/pkgs/development/ocaml-modules/ppx_deriving_yaml/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_deriving_yaml/default.nix
@@ -8,7 +8,7 @@ buildDunePackage rec {
 
   useDune2 = true;
 
-  minimalOCamlVersion = "4.08";
+  minimumOcamlVersion = "4.08";
 
   src = fetchurl {
     url = "https://github.com/patricoferris/ppx_deriving_yaml/releases/download/v${version}/ppx_deriving_yaml-v${version}.tbz";
diff --git a/pkgs/development/ocaml-modules/qcheck/core.nix b/pkgs/development/ocaml-modules/qcheck/core.nix
index efa3f11967ec..3dc27508c729 100644
--- a/pkgs/development/ocaml-modules/qcheck/core.nix
+++ b/pkgs/development/ocaml-modules/qcheck/core.nix
@@ -6,7 +6,7 @@ buildDunePackage rec {
 
   useDune2 = true;
 
-  minimalOCamlVersion = "4.08";
+  minimumOcamlVersion = "4.08";
 
   src = fetchFromGitHub {
     owner = "c-cube";
diff --git a/pkgs/development/ocaml-modules/rdbg/default.nix b/pkgs/development/ocaml-modules/rdbg/default.nix
index 9b33678590d5..32d56d284d0f 100644
--- a/pkgs/development/ocaml-modules/rdbg/default.nix
+++ b/pkgs/development/ocaml-modules/rdbg/default.nix
@@ -6,7 +6,7 @@ buildDunePackage rec {
 
   useDune2 = true;
 
-  minimalOCamlVersion = "4.07";
+  minimumOcamlVersion = "4.07";
 
   src = fetchurl {
     url = "http://www-verimag.imag.fr/DIST-TOOLS/SYNCHRONE/pool/rdbg.1.196.12.tgz";
diff --git a/pkgs/development/ocaml-modules/reason-native/pastel.nix b/pkgs/development/ocaml-modules/reason-native/pastel.nix
index a5abc4e219c5..3febeb3254e3 100644
--- a/pkgs/development/ocaml-modules/reason-native/pastel.nix
+++ b/pkgs/development/ocaml-modules/reason-native/pastel.nix
@@ -3,7 +3,7 @@
 {
   pname = "pastel";
 
-  minimalOCamlVersion = "4.05";
+  minimumOcamlVersion = "4.05";
 
   buildInputs = [
     reason
diff --git a/pkgs/development/ocaml-modules/resto/acl.nix b/pkgs/development/ocaml-modules/resto/acl.nix
index 7ac05cd62da8..5367a6c34e9f 100644
--- a/pkgs/development/ocaml-modules/resto/acl.nix
+++ b/pkgs/development/ocaml-modules/resto/acl.nix
@@ -4,7 +4,7 @@ buildDunePackage {
   pname = "resto-acl";
   inherit (resto) src version meta useDune2 doCheck;
 
-    minimalOCamlVersion = "4.05";
+    minimumOcamlVersion = "4.05";
 
   propagatedBuildInputs = [
     resto
diff --git a/pkgs/development/ocaml-modules/ringo/default.nix b/pkgs/development/ocaml-modules/ringo/default.nix
index 7bfd38b869da..5836890fc438 100644
--- a/pkgs/development/ocaml-modules/ringo/default.nix
+++ b/pkgs/development/ocaml-modules/ringo/default.nix
@@ -11,7 +11,7 @@ buildDunePackage rec {
     sha256 = "1zwha0ycv3rm3qnw7nkg2m08ibx39yxnx5fan4lnn82b0pdasjag";
   };
 
-  minimalOCamlVersion = "4.05";
+  minimumOcamlVersion = "4.05";
 
   useDune2 = true;
 
diff --git a/pkgs/development/ocaml-modules/ringo/lwt.nix b/pkgs/development/ocaml-modules/ringo/lwt.nix
index be9f5bbf2b22..b918ad1d8a3b 100644
--- a/pkgs/development/ocaml-modules/ringo/lwt.nix
+++ b/pkgs/development/ocaml-modules/ringo/lwt.nix
@@ -4,7 +4,7 @@ buildDunePackage {
   pname = "ringo-lwt";
   inherit (ringo) version src doCheck useDune2;
 
-  minimalOCamlVersion = "4.08";
+  minimumOcamlVersion = "4.08";
 
   propagatedBuildInputs = [
     ringo
diff --git a/pkgs/development/ocaml-modules/routes/default.nix b/pkgs/development/ocaml-modules/routes/default.nix
index a83d0db5d84d..69ff8c290136 100644
--- a/pkgs/development/ocaml-modules/routes/default.nix
+++ b/pkgs/development/ocaml-modules/routes/default.nix
@@ -5,7 +5,7 @@ buildDunePackage rec {
   version = "0.9.1";
 
   useDune2 = true;
-  minimalOCamlVersion = "4.05";
+  minimumOcamlVersion = "4.05";
 
   src = fetchurl {
     url = "https://github.com/anuragsoni/routes/releases/download/${version}/routes-${version}.tbz";
diff --git a/pkgs/development/ocaml-modules/secp256k1-internal/default.nix b/pkgs/development/ocaml-modules/secp256k1-internal/default.nix
index f7d3c1e41c56..1ab292c60ce5 100644
--- a/pkgs/development/ocaml-modules/secp256k1-internal/default.nix
+++ b/pkgs/development/ocaml-modules/secp256k1-internal/default.nix
@@ -21,7 +21,7 @@ buildDunePackage rec {
 
   useDune2 = true;
 
-  minimalOCamlVersion = "4.08";
+  minimumOcamlVersion = "4.08";
 
   propagatedBuildInputs = [
     gmp
diff --git a/pkgs/development/ocaml-modules/tezos/protocol-compiler.nix b/pkgs/development/ocaml-modules/tezos/protocol-compiler.nix
index 6178fb6c0811..e986612bd8a4 100644
--- a/pkgs/development/ocaml-modules/tezos/protocol-compiler.nix
+++ b/pkgs/development/ocaml-modules/tezos/protocol-compiler.nix
@@ -17,7 +17,7 @@ buildDunePackage {
   inherit (tezos-stdlib) version useDune2;
   src = "${tezos-stdlib.base_src}/src/lib_protocol_compiler";
 
-  minimalOCamlVersion = "4.10";
+  minimumOcamlVersion = "4.10";
 
   propagatedBuildInputs = [
     tezos-protocol-environment
diff --git a/pkgs/development/ocaml-modules/tezos/protocol-environment-packer.nix b/pkgs/development/ocaml-modules/tezos/protocol-environment-packer.nix
index 3aa5e0f6fca8..be108cf6fa10 100644
--- a/pkgs/development/ocaml-modules/tezos/protocol-environment-packer.nix
+++ b/pkgs/development/ocaml-modules/tezos/protocol-environment-packer.nix
@@ -8,7 +8,7 @@ buildDunePackage {
   inherit (tezos-stdlib) version useDune2;
   src = "${tezos-stdlib.base_src}/src/lib_protocol_environment";
 
-  minimalOCamlVersion = "4.03";
+  minimumOcamlVersion = "4.03";
 
   doCheck = true;
 
diff --git a/pkgs/development/ocaml-modules/tezos/stdlib.nix b/pkgs/development/ocaml-modules/tezos/stdlib.nix
index 07ec63785bea..dc96738de35b 100644
--- a/pkgs/development/ocaml-modules/tezos/stdlib.nix
+++ b/pkgs/development/ocaml-modules/tezos/stdlib.nix
@@ -26,7 +26,7 @@ buildDunePackage rec {
 
   src = "${base_src}/src/lib_stdlib";
 
-  minimalOCamlVersion = "4.10.0";
+  minimumOcamlVersion = "4.10.0";
 
   useDune2 = true;
 
diff --git a/pkgs/development/ocaml-modules/torch/default.nix b/pkgs/development/ocaml-modules/torch/default.nix
index 1cf84dd4938e..09b7d74dd0b2 100644
--- a/pkgs/development/ocaml-modules/torch/default.nix
+++ b/pkgs/development/ocaml-modules/torch/default.nix
@@ -21,7 +21,7 @@ buildDunePackage rec {
 
   useDune2 = true;
 
-  minimalOCamlVersion = "4.08";
+  minimumOcamlVersion = "4.08";
 
   src = fetchFromGitHub {
     owner = "LaurentMazare";
diff --git a/pkgs/development/ocaml-modules/type_conv/112.01.01.nix b/pkgs/development/ocaml-modules/type_conv/112.01.01.nix
index 3fa9042b0351..a260dd70136e 100644
--- a/pkgs/development/ocaml-modules/type_conv/112.01.01.nix
+++ b/pkgs/development/ocaml-modules/type_conv/112.01.01.nix
@@ -1,7 +1,7 @@
 { lib, fetchurl, buildOcaml}:
 
 buildOcaml rec {
-  minimumSupportedOcamlVersion = "4.02";
+  minimumOcamlVersion = "4.02";
 
   name = "type_conv";
   version = "113.00.02";
diff --git a/pkgs/development/ocaml-modules/typerep/default.nix b/pkgs/development/ocaml-modules/typerep/default.nix
index 5a38bd708f7b..9667e373765b 100644
--- a/pkgs/development/ocaml-modules/typerep/default.nix
+++ b/pkgs/development/ocaml-modules/typerep/default.nix
@@ -4,7 +4,7 @@ buildOcaml rec {
   name = "typerep";
   version = "112.24.00";
 
-  minimumSupportedOcamlVersion = "4.00";
+  minimumOcamlVersion = "4.00";
 
   src = fetchFromGitHub {
     owner = "janestreet";
diff --git a/pkgs/development/ocaml-modules/uri/sexp.nix b/pkgs/development/ocaml-modules/uri/sexp.nix
index 83be70c36497..fbddc580668b 100644
--- a/pkgs/development/ocaml-modules/uri/sexp.nix
+++ b/pkgs/development/ocaml-modules/uri/sexp.nix
@@ -1,12 +1,9 @@
 { lib, ocaml, buildDunePackage, uri, ounit, ppx_sexp_conv, sexplib0 }:
 
-if !lib.versionAtLeast ocaml.version "4.04"
-then throw "uri-sexp is not available for OCaml ${ocaml.version}"
-else
-
 buildDunePackage {
   pname = "uri-sexp";
   inherit (uri) version useDune2 src meta;
+  minimumOCamlVersion = "4.04";
 
   checkInputs = [ ounit ];
   propagatedBuildInputs = [ ppx_sexp_conv sexplib0 uri ];
diff --git a/pkgs/development/ocaml-modules/variantslib/default.nix b/pkgs/development/ocaml-modules/variantslib/default.nix
index aaddda3c11bc..b9cdb983f4fc 100644
--- a/pkgs/development/ocaml-modules/variantslib/default.nix
+++ b/pkgs/development/ocaml-modules/variantslib/default.nix
@@ -8,7 +8,7 @@ buildOcaml rec {
   name = "variantslib";
   version = "109.15.03";
 
-  minimumSupportedOcamlVersion = "4.00";
+  minimumOcamlVersion = "4.00";
 
   src = fetchFromGitHub {
     owner = "janestreet";
