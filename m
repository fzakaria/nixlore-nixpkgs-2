From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.trace:_0.2_=E2=86=92_0.3?=
Date: Wed, 30 Aug 2023 05:34:28 +0000
Message-ID: <252268.patch.310aa59a932d@nixpkgs.nixlore.dev>
In-Reply-To: <252268@nixpkgs.nixlore.dev>
References: <252268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252268/commits/310aa59a932dfeb23231e3cd750a7f19e567cd0f
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/trace/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/trace/default.nix b/pkgs/development/ocaml-modules/trace/default.nix
index 208a879b1d1c2..a27a61d4baf16 100644
--- a/pkgs/development/ocaml-modules/trace/default.nix
+++ b/pkgs/development/ocaml-modules/trace/default.nix
@@ -2,19 +2,19 @@
 
 buildDunePackage rec {
   pname = "trace";
-  version = "0.2";
+  version = "0.3";
 
-  minimalOCamlVersion = "4.05";
+  minimalOCamlVersion = "4.07";
 
   src = fetchurl {
-    url = "https://github.com/c-cube/trace/releases/download/v${version}/trace-${version}.tbz";
-    hash = "sha256-iScnZxjgzDqZFxbDDXB0K4TkdDJDcrMC03sK/ltbqJQ=";
+    url = "https://github.com/c-cube/ocaml-trace/releases/download/${version}/trace-${version}.tbz";
+    hash = "sha256-Krq6qYO7tKJktTRjFrdmONPHfjrd81Ighsb9nmG9ZQU=";
   };
 
   meta = {
     description = "Common interface for tracing/instrumentation libraries in OCaml";
     license = lib.licenses.mit;
-    homepage = "https://c-cube.github.io/trace/";
+    homepage = "https://c-cube.github.io/ocaml-trace/";
     maintainers = [ lib.maintainers.vbgl ];
   };
 
