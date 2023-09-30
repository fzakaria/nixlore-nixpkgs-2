From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] cargo-shuttle: 0.28.0 -> 0.28.1
Date: Sat, 30 Sep 2023 14:19:54 +0000
Message-ID: <258204.patch.45aae1f6c345@nixpkgs.nixlore.dev>
In-Reply-To: <258204@nixpkgs.nixlore.dev>
References: <258204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258204/commits/45aae1f6c34524be6e3c8beadf72b951680d3585
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/shuttle-hq/shuttle/compare/v0.28.0...v0.28.1

Changelog: https://github.com/shuttle-hq/shuttle/releases/tag/v0.28.1
---
 pkgs/development/tools/rust/cargo-shuttle/Cargo.lock  | 2 +-
 pkgs/development/tools/rust/cargo-shuttle/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-shuttle/Cargo.lock b/pkgs/development/tools/rust/cargo-shuttle/Cargo.lock
index 69c75963f3a1..48304081a7f6 100644
--- a/pkgs/development/tools/rust/cargo-shuttle/Cargo.lock
+++ b/pkgs/development/tools/rust/cargo-shuttle/Cargo.lock
@@ -1086,7 +1086,7 @@ dependencies = [
 
 [[package]]
 name = "cargo-shuttle"
-version = "0.28.0"
+version = "0.28.1"
 dependencies = [
  "anyhow",
  "assert_cmd",
diff --git a/pkgs/development/tools/rust/cargo-shuttle/default.nix b/pkgs/development/tools/rust/cargo-shuttle/default.nix
index b8d5cf527046..93cd93d4d624 100644
--- a/pkgs/development/tools/rust/cargo-shuttle/default.nix
+++ b/pkgs/development/tools/rust/cargo-shuttle/default.nix
@@ -10,13 +10,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-shuttle";
-  version = "0.28.0";
+  version = "0.28.1";
 
   src = fetchFromGitHub {
     owner = "shuttle-hq";
     repo = "shuttle";
     rev = "v${version}";
-    hash = "sha256-iBUd42MEfDFMhHXBrgrJaihUeYTRpVt4jFQaKCKhNlc=";
+    hash = "sha256-j4YFCvBvNJbzxaOwguhczWQt1CzCAMQsxZAVgJoLgUs=";
   };
 
   cargoLock = {
