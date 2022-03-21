From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.core_kernel: 0.14.1 -> 0.14.2
Date: Mon, 21 Mar 2022 07:52:33 +0000
Message-ID: <165075.patch.07f9d67bb0d8@nixpkgs.nixlore.dev>
In-Reply-To: <165075@nixpkgs.nixlore.dev>
References: <165075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165075/commits/07f9d67bb0d897d0faedfcf2b64b3f683278df1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/janestreet/0.14.nix         | 38 +++++++++----------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/ocaml-modules/janestreet/0.14.nix b/pkgs/development/ocaml-modules/janestreet/0.14.nix
index 2f9aeea1d628..26e0f9a5fda8 100644
--- a/pkgs/development/ocaml-modules/janestreet/0.14.nix
+++ b/pkgs/development/ocaml-modules/janestreet/0.14.nix
@@ -11,7 +11,7 @@ with self;
 
   accessor = janePackage {
     pname = "accessor";
-    version = "0.14.1";
+    version = "0.14.2";
     minimumOCamlVersion = "4.09";
     hash = "0wm2081kzd5zsqs516cn3f975bnnmnyynv8fa818gmfa65i6mxm8";
     meta.description = "A library that makes it nicer to work with nested functional data structures";
@@ -20,7 +20,7 @@ with self;
 
   accessor_async = janePackage {
     pname = "accessor_async";
-    version = "0.14.1";
+    version = "0.14.2";
     minimumOCamlVersion = "4.09";
     hash = "1193hzvlzm7vcl9p67fs8al2pvkw9n2wz009m2l3lp35mrx8aq1w";
     meta.description = "Accessors for Async types, for use with the Accessor library";
@@ -29,7 +29,7 @@ with self;
 
   accessor_base = janePackage {
     pname = "accessor_base";
-    version = "0.14.1";
+    version = "0.14.2";
     minimumOCamlVersion = "4.09";
     hash = "1xjbvvijkyw4dlys47x4896y3kqm2zn0yg60cqrp57i2dwxg0nsj";
     meta.description = "Accessors for Base types, for use with the Accessor library";
@@ -39,7 +39,7 @@ with self;
   accessor_core = janePackage {
     minimumOCamlVersion = "4.09";
     pname = "accessor_core";
-    version = "0.14.1";
+    version = "0.14.2";
     hash = "1cdkv34m6czhacivpbb2sasj83fgcid6gnqk30ig9i84z8nh2gw2";
     meta.description = "Accessors for Core types, for use with the Accessor library";
     meta.broken = true; # Not compatible with ppxlib ≥ 0.23
@@ -147,7 +147,7 @@ with self;
 
   base = janePackage {
     pname = "base";
-    version = "0.14.1";
+    version = "0.14.2";
     hash = "1hizjxmiqlj2zzkwplzjamw9rbnl0kh44sxgjpzdij99qnfkzylf";
     minimumOCamlVersion = "4.07";
     meta.description = "Full standard library replacement for OCaml";
@@ -166,7 +166,7 @@ with self;
 
   base_quickcheck = janePackage {
     pname = "base_quickcheck";
-    version = "0.14.1";
+    version = "0.14.2";
     hash = "0apq3d9xb0zdaqsl4cjk5skyig57ff1plndb2mh0nn3czvfhifxs";
     minimumOCamlVersion = "4.04.2";
     meta.description = "Randomized testing framework, designed for compatibility with Base";
@@ -209,7 +209,7 @@ with self;
 
   core = janePackage {
     pname = "core";
-    version = "0.14.1";
+    version = "0.14.2";
     hash = "1isrcl07nkmdm6akqsqs9z8s6zvva2lvg47kaagy7gsbyszrqb82";
     meta.description = "System-independent part of Core";
     buildInputs = [ jst-config ];
@@ -233,8 +233,8 @@ with self;
 
   core_kernel = janePackage {
     pname = "core_kernel";
-    version = "0.14.1";
-    hash = "0pikg4ln6177gbs0jfix7xj50zlcm7058h64lxnd7wspnj7mq8sd";
+    version = "0.14.2";
+    hash = "sha256-XbaPGirlpTshMkDbp0lr5IYYpMSa1HwfMFaUanBOu+8=";
     meta.description = "System-independent part of Core";
     buildInputs = [ jst-config ];
     propagatedBuildInputs = [ base_bigstring sexplib ];
@@ -293,7 +293,7 @@ with self;
 
   higher_kinded = janePackage {
     pname = "higher_kinded";
-    version = "0.14.1";
+    version = "0.14.2";
     minimumOCamlVersion = "4.09";
     hash = "05jvxgqsx3j2v8rqpd91ah76dgc1q2dz38kjklmx0vms4r4gvlsx";
     meta.description = "A library with an encoding of higher kinded types in OCaml";
@@ -354,7 +354,7 @@ with self;
 
   parsexp = janePackage {
     pname = "parsexp";
-    version = "0.14.1";
+    version = "0.14.2";
     hash = "1nr0ncb8l2mkk8pqzknr7fsqw5kpz8y102kyv5bc0x7c36v0d4zy";
     minimumOCamlVersion = "4.04.2";
     meta.description = "S-expression parsing library";
@@ -403,7 +403,7 @@ with self;
 
   ppx_bench = janePackage {
     pname = "ppx_bench";
-    version = "0.14.1";
+    version = "0.14.2";
     hash = "12r7jgqgpb4i4cry3rgyl2nmxcscs5w7mmk06diz7i49r27p96im";
     minimumOCamlVersion = "4.04.2";
     meta.description = "Syntax extension for writing in-line benchmarks in ocaml code";
@@ -438,7 +438,7 @@ with self;
 
   ppx_custom_printf = janePackage {
     pname = "ppx_custom_printf";
-    version = "0.14.1";
+    version = "0.14.2";
     hash = "0c1m65kn27zvwmfwy7kk46ga76yw2a3ik9jygpy1b6nn6pi026w9";
     minimumOCamlVersion = "4.04.2";
     meta.description = "Printf-style format-strings for user-defined string conversion";
@@ -455,7 +455,7 @@ with self;
 
   ppx_expect = janePackage {
     pname = "ppx_expect";
-    version = "0.14.1";
+    version = "0.14.2";
     hash = "0vbbnjrzpyk5p0js21lafr6fcp2wqka89p1876rdf472cmg0l7fv";
     minimumOCamlVersion = "4.04.2";
     meta.description = "Cram like framework for OCaml";
@@ -499,7 +499,7 @@ with self;
 
   ppx_inline_test = janePackage {
     pname = "ppx_inline_test";
-    version = "0.14.1";
+    version = "0.14.2";
     hash = "1ajdna1m9l1l3nfigyy33zkfa3yarfr6s086jdw2pcfwlq1fhhl4";
     minimumOCamlVersion = "4.04.2";
     meta.description = "Syntax extension for writing in-line tests in ocaml code";
@@ -517,7 +517,7 @@ with self;
 
   ppx_js_style = janePackage {
     pname = "ppx_js_style";
-    version = "0.14.1";
+    version = "0.14.2";
     hash = "16ax6ww9h36xyn9acbm8zxv0ajs344sm37lgj2zd2bvgsqv24kxj";
     minimumOCamlVersion = "4.04.2";
     meta.description = "Code style checker for Jane Street Packages";
@@ -604,7 +604,7 @@ with self;
 
   ppx_sexp_message = janePackage {
     pname = "ppx_sexp_message";
-    version = "0.14.1";
+    version = "0.14.2";
     hash = "1lvsr0d68kakih1ll33hy6dxbjkly6lmky4q6z0h0hrcbd6z48k4";
     minimumOCamlVersion = "4.04.2";
     meta.description = "A ppx rewriter for easy construction of s-expressions";
@@ -621,7 +621,7 @@ with self;
 
   ppx_stable = janePackage {
     pname = "ppx_stable";
-    version = "0.14.1";
+    version = "0.14.2";
     hash = "1sp1kn23qr0pfypa4ilvhqq5y11y13xpfygfl582ra9kik5xqfa1";
     minimumOCamlVersion = "4.04.2";
     meta.description = "Stable types conversions generator";
@@ -630,7 +630,7 @@ with self;
 
   ppx_string = janePackage {
     pname = "ppx_string";
-    version = "0.14.1";
+    version = "0.14.2";
     minimumOCamlVersion = "4.04.2";
     hash = "0a8khmg0y32kyn3q6idwgh0d6d1s6ms1w75gj3dzng0v7y4h6jx4";
     meta.description = "Ppx extension for string interpolation";
