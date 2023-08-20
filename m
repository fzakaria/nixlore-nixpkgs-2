From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veilid: 0.1.9 -> 0.1.10
Date: Sun, 20 Aug 2023 17:07:19 +0000
Message-ID: <250385.patch.93b7095e087b@nixpkgs.nixlore.dev>
In-Reply-To: <250385@nixpkgs.nixlore.dev>
References: <250385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250385/commits/93b7095e087b4fd6fae18dc1e49d0fd478afdacc
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/veilid/Cargo.lock  | 16 ++++++++--------
 pkgs/tools/networking/veilid/default.nix |  4 ++--
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/networking/veilid/Cargo.lock b/pkgs/tools/networking/veilid/Cargo.lock
index 8a9ca65d4716..ebd2d157cf31 100644
--- a/pkgs/tools/networking/veilid/Cargo.lock
+++ b/pkgs/tools/networking/veilid/Cargo.lock
@@ -1562,9 +1562,9 @@ dependencies = [
 
 [[package]]
 name = "deranged"
-version = "0.3.7"
+version = "0.3.8"
 source = "registry+https://github.com/rust-lang/crates.io-index"
-checksum = "7684a49fb1af197853ef7b2ee694bc1f5b4179556f1e5710e1760c5db6f5e929"
+checksum = "f2696e8a945f658fd14dc3b87242e6b80cd0f36ff04ea560fa39082368847946"
 
 [[package]]
 name = "derivative"
@@ -5642,7 +5642,7 @@ checksum = "f1bddf1187be692e79c5ffeab891132dfb0f236ed36a43c7ed39f1165ee20191"
 
 [[package]]
 name = "veilid-cli"
-version = "0.1.9"
+version = "0.1.10"
 dependencies = [
  "arboard",
  "async-std",
@@ -5678,7 +5678,7 @@ dependencies = [
 
 [[package]]
 name = "veilid-core"
-version = "0.1.9"
+version = "0.1.10"
 dependencies = [
  "argon2",
  "async-io",
@@ -5781,7 +5781,7 @@ dependencies = [
 
 [[package]]
 name = "veilid-flutter"
-version = "0.1.9"
+version = "0.1.10"
 dependencies = [
  "allo-isolate",
  "async-std",
@@ -5810,7 +5810,7 @@ dependencies = [
 
 [[package]]
 name = "veilid-server"
-version = "0.1.9"
+version = "0.1.10"
 dependencies = [
  "ansi_term",
  "async-std",
@@ -5860,7 +5860,7 @@ dependencies = [
 
 [[package]]
 name = "veilid-tools"
-version = "0.1.9"
+version = "0.1.10"
 dependencies = [
  "android-logd-logger",
  "async-lock",
@@ -5911,7 +5911,7 @@ dependencies = [
 
 [[package]]
 name = "veilid-wasm"
-version = "0.1.9"
+version = "0.1.10"
 dependencies = [
  "cfg-if 1.0.0",
  "console_error_panic_hook",
diff --git a/pkgs/tools/networking/veilid/default.nix b/pkgs/tools/networking/veilid/default.nix
index ced8ec73d577..7dada12bb85b 100644
--- a/pkgs/tools/networking/veilid/default.nix
+++ b/pkgs/tools/networking/veilid/default.nix
@@ -10,14 +10,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "veilid";
-  version = "0.1.9";
+  version = "0.1.10";
 
   src = fetchFromGitLab {
     owner = "veilid";
     repo = pname;
     rev = "v${version}";
     fetchSubmodules = true;
-    sha256 = "sha256-mkb10JishprTyHV5lsFp/P57E2xTX+baHkJM4K2p4x4=";
+    sha256 = "sha256-43VCv0MqRIqKioM5Uj3sap9SvGnjgrZFxGPG98hk1v0=";
   };
 
   cargoLock = {
