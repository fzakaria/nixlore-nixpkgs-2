From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_ocamlPackages.io-page:_2.4.0_=E2=86=92_3.0.0?=
Date: Sun, 26 Jun 2022 19:26:23 +0000
Message-ID: <179241.patch.0f091d012f34@nixpkgs.nixlore.dev>
In-Reply-To: <179241@nixpkgs.nixlore.dev>
References: <179241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179241/commits/0f091d012f34985298c63351f520043842087cda
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/io-page/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/io-page/default.nix b/pkgs/development/ocaml-modules/io-page/default.nix
index 97c941c89183..eeb92c3eb28e 100644
--- a/pkgs/development/ocaml-modules/io-page/default.nix
+++ b/pkgs/development/ocaml-modules/io-page/default.nix
@@ -2,13 +2,13 @@
 
 buildDunePackage rec {
   pname = "io-page";
-  version = "2.4.0";
+  version = "3.0.0";
 
-  minimalOCamlVersion = "4.02.3";
+  minimalOCamlVersion = "4.08";
 
   src = fetchurl {
-    url = "https://github.com/mirage/${pname}/releases/download/v${version}/${pname}-v${version}.tbz";
-    sha256 = "sha256-gMr0AfnDifHM912TstgkI+Q0FxB1rAyb0Abfospt9EI=";
+    url = "https://github.com/mirage/${pname}/releases/download/v${version}/${pname}-${version}.tbz";
+    sha256 = "sha256-DjbKdNkFa6YQgJDLmLsuvyrweb4/TNvqAiggcj/3hu4=";
   };
 
   propagatedBuildInputs = [ cstruct bigarray-compat ];
