From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] egglog: unstable-2023-05-22 -> unstable-2023-06-11
Date: Sat, 17 Jun 2023 13:28:16 +0000
Message-ID: <238266.patch.8321b1e71ee1@nixpkgs.nixlore.dev>
In-Reply-To: <238266@nixpkgs.nixlore.dev>
References: <238266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238266/commits/8321b1e71ee1a7c8558e70dded7d9ae09b410700
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/egraphs-good/egglog/compare/5242b50051c339d55009860d4dff80125fdcedfd...c7ef8b000caf7fa17f6127847db4b9c285c03f09
---
 pkgs/applications/science/logic/egglog/Cargo.lock  | 4 ++--
 pkgs/applications/science/logic/egglog/default.nix | 7 +++----
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/science/logic/egglog/Cargo.lock b/pkgs/applications/science/logic/egglog/Cargo.lock
index 2c0a2b71f4db..e61131fe5ed8 100644
--- a/pkgs/applications/science/logic/egglog/Cargo.lock
+++ b/pkgs/applications/science/logic/egglog/Cargo.lock
@@ -185,7 +185,7 @@ dependencies = [
 ]
 
 [[package]]
-name = "egg-smol"
+name = "egglog"
 version = "0.1.0"
 dependencies = [
  "clap",
@@ -906,7 +906,7 @@ name = "web-demo"
 version = "0.1.0"
 dependencies = [
  "console_error_panic_hook",
- "egg-smol",
+ "egglog",
  "js-sys",
  "log",
  "wasm-bindgen",
diff --git a/pkgs/applications/science/logic/egglog/default.nix b/pkgs/applications/science/logic/egglog/default.nix
index c05ea10db2bb..cf8892d00860 100644
--- a/pkgs/applications/science/logic/egglog/default.nix
+++ b/pkgs/applications/science/logic/egglog/default.nix
@@ -5,13 +5,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "egglog";
-  version = "unstable-2023-05-22";
+  version = "unstable-2023-06-11";
 
   src = fetchFromGitHub {
     owner = "egraphs-good";
     repo = "egglog";
-    rev = "5242b50051c339d55009860d4dff80125fdcedfd";
-    hash = "sha256-N04CfITLEr4D4s6bUi0eRQdAVy6Ztq3Ml0365of7i0U=";
+    rev = "c7ef8b000caf7fa17f6127847db4b9c285c03f09";
+    hash = "sha256-OGuqC/HgH7UhUhW5RU8nkqj6roPjXXOyVRHmnJdIolg=";
   };
 
   cargoLock = {
@@ -27,6 +27,5 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/egraphs-good/egglog";
     license = licenses.mit;
     maintainers = with maintainers; [ figsoda ];
-    mainProgram = "egg-smol";
   };
 }
