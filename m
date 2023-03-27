From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlab: 5.4.0 -> 5.4.1
Date: Mon, 27 Mar 2023 13:24:17 +0000
Message-ID: <223383.patch.e20cbb498d93@nixpkgs.nixlore.dev>
In-Reply-To: <223383@nixpkgs.nixlore.dev>
References: <223383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223383/commits/e20cbb498d937fbcfdf0f2804bb396db26b8c4c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/texlab/Cargo.lock  | 2 +-
 pkgs/development/tools/misc/texlab/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/texlab/Cargo.lock b/pkgs/development/tools/misc/texlab/Cargo.lock
index 59566d3b4994..7349b26f7d23 100644
--- a/pkgs/development/tools/misc/texlab/Cargo.lock
+++ b/pkgs/development/tools/misc/texlab/Cargo.lock
@@ -1593,7 +1593,7 @@ dependencies = [
 
 [[package]]
 name = "texlab"
-version = "5.4.0"
+version = "5.4.1"
 dependencies = [
  "anyhow",
  "assert_unordered",
diff --git a/pkgs/development/tools/misc/texlab/default.nix b/pkgs/development/tools/misc/texlab/default.nix
index 63f4ca45a942..2f47fb46ffa6 100644
--- a/pkgs/development/tools/misc/texlab/default.nix
+++ b/pkgs/development/tools/misc/texlab/default.nix
@@ -15,13 +15,13 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "texlab";
-  version = "5.4.0";
+  version = "5.4.1";
 
   src = fetchFromGitHub {
     owner = "latex-lsp";
     repo = "texlab";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-2P+aidfYkO8l9VjqTstXbksyGTQ3porJhrBYod9oCYQ=";
+    sha256 = "sha256-rTYcYq8SL404A/ke5Rb9QcCtwHKhs+84TQGNqRn11HM=";
   };
 
   cargoLock = {
