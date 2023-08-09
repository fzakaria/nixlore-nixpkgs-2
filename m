From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-component: unstable-2023-07-28 -> unstable-2023-08-03
Date: Wed, 09 Aug 2023 20:51:22 +0000
Message-ID: <248198.patch.46a69716f535@nixpkgs.nixlore.dev>
In-Reply-To: <248198@nixpkgs.nixlore.dev>
References: <248198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248198/commits/46a69716f5352236be2b436beadc44be6a1a8063
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bytecodealliance/cargo-component/compare/b58f10c867f666c1c799b766fb8cd1941ede8ed7...d14cef65719d0d186218d1dfe5f04bbbf295dc80
---
 .../tools/rust/cargo-component/Cargo.lock     | 33 +++++++++++++++++++
 .../tools/rust/cargo-component/default.nix    |  6 ++--
 2 files changed, 36 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-component/Cargo.lock b/pkgs/development/tools/rust/cargo-component/Cargo.lock
index 78bd6c46917f..2f20d5bb942a 100644
--- a/pkgs/development/tools/rust/cargo-component/Cargo.lock
+++ b/pkgs/development/tools/rust/cargo-component/Cargo.lock
@@ -3728,6 +3728,39 @@ dependencies = [
  "winapi",
 ]
 
+[[package]]
+name = "wit"
+version = "0.1.0"
+dependencies = [
+ "anyhow",
+ "assert_cmd",
+ "bytes",
+ "cargo-component-core",
+ "clap",
+ "futures",
+ "indexmap 2.0.0",
+ "log",
+ "p256",
+ "predicates",
+ "pretty_env_logger",
+ "rand_core",
+ "rpassword",
+ "semver",
+ "serde",
+ "tokio",
+ "tokio-util",
+ "toml_edit",
+ "url",
+ "warg-client",
+ "warg-crypto",
+ "warg-protocol",
+ "warg-server",
+ "wasm-metadata 0.10.1",
+ "wasmparser 0.110.0",
+ "wit-component 0.13.1",
+ "wit-parser",
+]
+
 [[package]]
 name = "wit-bindgen"
 version = "0.9.0"
diff --git a/pkgs/development/tools/rust/cargo-component/default.nix b/pkgs/development/tools/rust/cargo-component/default.nix
index 9269ff431f13..2afb2d786875 100644
--- a/pkgs/development/tools/rust/cargo-component/default.nix
+++ b/pkgs/development/tools/rust/cargo-component/default.nix
@@ -9,13 +9,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "cargo-component";
-  version = "unstable-2023-07-28";
+  version = "unstable-2023-08-03";
 
   src = fetchFromGitHub {
     owner = "bytecodealliance";
     repo = "cargo-component";
-    rev = "b58f10c867f666c1c799b766fb8cd1941ede8ed7";
-    hash = "sha256-BwrbenOg+Q6BAy/Mn8AHB0VvvIZ0cYvq4r791QEFTdo=";
+    rev = "d14cef65719d0d186218d1dfe5f04bbbf295dc80";
+    hash = "sha256-dFaboXF5NXPE2xcJWanyP5WYpqJBq+xKpi6snNfIWJg=";
   };
 
   cargoLock = {
