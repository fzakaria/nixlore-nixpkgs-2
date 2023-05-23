From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] millet: 0.9.7 -> 0.9.8
Date: Tue, 23 May 2023 23:53:04 +0000
Message-ID: <233703.patch.9babe90b02f8@nixpkgs.nixlore.dev>
In-Reply-To: <233703@nixpkgs.nixlore.dev>
References: <233703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233703/commits/9babe90b02f8c1878dc4b6b4c729da2145de92a4
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/azdavis/millet/compare/v0.9.7...v0.9.8

Changelog: https://github.com/azdavis/millet/raw/v0.9.8/docs/CHANGELOG.md
---
 .../tools/language-servers/millet/Cargo.lock  | 68 +++++++++----------
 .../tools/language-servers/millet/default.nix |  4 +-
 2 files changed, 36 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/tools/language-servers/millet/Cargo.lock b/pkgs/development/tools/language-servers/millet/Cargo.lock
index 22fc9fd09a91..69520391f888 100644
--- a/pkgs/development/tools/language-servers/millet/Cargo.lock
+++ b/pkgs/development/tools/language-servers/millet/Cargo.lock
@@ -28,7 +28,7 @@ dependencies = [
 
 [[package]]
 name = "analysis"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "config",
  "diagnostic",
@@ -107,7 +107,7 @@ checksum = "baf1de4339761588bc0619e3cbc0120ee582ebb74b53b4efbf79117bd2da40fd"
 
 [[package]]
 name = "chain-map"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "fast-hash",
  "str-util",
@@ -120,7 +120,7 @@ source = "git+https://github.com/azdavis/language-util.git#13b015c6a11357b2b9a7e
 
 [[package]]
 name = "cm-syntax"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "lex-util",
  "paths",
@@ -139,7 +139,7 @@ dependencies = [
 
 [[package]]
 name = "config"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "fast-hash",
  "serde",
@@ -384,7 +384,7 @@ dependencies = [
 
 [[package]]
 name = "input"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "cm-syntax",
  "config",
@@ -443,7 +443,7 @@ checksum = "1dabfe0d01e15fde0eba33b9de62475c59e681a47ce4ffe0534af2577a3f8524"
 
 [[package]]
 name = "lang-srv"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "analysis",
  "anyhow",
@@ -471,7 +471,7 @@ checksum = "e2abad23fbc42b3700f2f279844dc832adb2b2eb069b2df918f455c4e18cc646"
 
 [[package]]
 name = "lex-util"
-version = "0.9.7"
+version = "0.9.8"
 
 [[package]]
 name = "libc"
@@ -546,7 +546,7 @@ dependencies = [
 
 [[package]]
 name = "millet-cli"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "analysis",
  "config",
@@ -561,7 +561,7 @@ dependencies = [
 
 [[package]]
 name = "millet-ls"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "anyhow",
  "env_logger",
@@ -590,7 +590,7 @@ dependencies = [
 
 [[package]]
 name = "mlb-hir"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "fast-hash",
  "paths",
@@ -601,7 +601,7 @@ dependencies = [
 
 [[package]]
 name = "mlb-statics"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "config",
  "diagnostic",
@@ -625,7 +625,7 @@ dependencies = [
 
 [[package]]
 name = "mlb-syntax"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "lex-util",
  "paths",
@@ -697,7 +697,7 @@ dependencies = [
 
 [[package]]
 name = "panic-hook"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "better-panic",
 ]
@@ -891,7 +891,7 @@ dependencies = [
 
 [[package]]
 name = "slash-var-path"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "fast-hash",
  "str-util",
@@ -899,14 +899,14 @@ dependencies = [
 
 [[package]]
 name = "sml-comment"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "sml-syntax",
 ]
 
 [[package]]
 name = "sml-dynamics"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "fast-hash",
  "fmt-util",
@@ -917,7 +917,7 @@ dependencies = [
 
 [[package]]
 name = "sml-dynamics-tests"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "config",
  "sml-dynamics",
@@ -932,7 +932,7 @@ dependencies = [
 
 [[package]]
 name = "sml-file-syntax"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "config",
  "elapsed",
@@ -946,7 +946,7 @@ dependencies = [
 
 [[package]]
 name = "sml-fixity"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "fast-hash",
  "once_cell",
@@ -955,7 +955,7 @@ dependencies = [
 
 [[package]]
 name = "sml-hir"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "la-arena",
  "sml-lab",
@@ -966,7 +966,7 @@ dependencies = [
 
 [[package]]
 name = "sml-hir-lower"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "config",
  "diagnostic",
@@ -980,14 +980,14 @@ dependencies = [
 
 [[package]]
 name = "sml-lab"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "str-util",
 ]
 
 [[package]]
 name = "sml-lex"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "diagnostic",
  "lex-util",
@@ -1001,7 +1001,7 @@ source = "git+https://github.com/azdavis/sml-libs.git#7ae671a607a143fd8529e34019
 
 [[package]]
 name = "sml-naive-fmt"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "fast-hash",
  "sml-comment",
@@ -1010,11 +1010,11 @@ dependencies = [
 
 [[package]]
 name = "sml-namespace"
-version = "0.9.7"
+version = "0.9.8"
 
 [[package]]
 name = "sml-parse"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "diagnostic",
  "event-parse",
@@ -1026,14 +1026,14 @@ dependencies = [
 
 [[package]]
 name = "sml-path"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "str-util",
 ]
 
 [[package]]
 name = "sml-scon"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "num-bigint",
  "num-traits",
@@ -1042,7 +1042,7 @@ dependencies = [
 
 [[package]]
 name = "sml-statics"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "chain-map",
  "config",
@@ -1063,7 +1063,7 @@ dependencies = [
 
 [[package]]
 name = "sml-statics-types"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "chain-map",
  "code-h2-md-map",
@@ -1080,7 +1080,7 @@ dependencies = [
 
 [[package]]
 name = "sml-syntax"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "char-name",
  "code-h2-md-map",
@@ -1093,7 +1093,7 @@ dependencies = [
 
 [[package]]
 name = "sml-ty-var-scope"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "fast-hash",
  "sml-hir",
@@ -1161,7 +1161,7 @@ dependencies = [
 
 [[package]]
 name = "tests"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "analysis",
  "cm-syntax",
@@ -1495,7 +1495,7 @@ dependencies = [
 
 [[package]]
 name = "xtask"
-version = "0.9.7"
+version = "0.9.8"
 dependencies = [
  "anyhow",
  "flate2",
diff --git a/pkgs/development/tools/language-servers/millet/default.nix b/pkgs/development/tools/language-servers/millet/default.nix
index 6e2fd5234da3..931367e2c9ed 100644
--- a/pkgs/development/tools/language-servers/millet/default.nix
+++ b/pkgs/development/tools/language-servers/millet/default.nix
@@ -2,13 +2,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "millet";
-  version = "0.9.7";
+  version = "0.9.8";
 
   src = fetchFromGitHub {
     owner = "azdavis";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-4VPxeviXRWyP2pviNg5jST+uzvUA6gAoA/Fnt1daLYc=";
+    hash = "sha256-04XP5Mw41KRCB1n1iqSxBXXCiVLO8UN05SoaVqMnwjU=";
   };
 
   cargoLock = {
