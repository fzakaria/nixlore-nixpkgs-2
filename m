From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_lightningcss:_1.19.0_=E2=86=92_1.20.0?=
Date: Sun, 23 Apr 2023 03:50:46 +0000
Message-ID: <227736.patch.8fd5c68f51c8@nixpkgs.nixlore.dev>
In-Reply-To: <227736@nixpkgs.nixlore.dev>
References: <227736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227736/commits/8fd5c68f51c8270ca794aa1f62b9cc99d57ebb97
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes lightningcss’s proprietary code forge:
https://github.com/parcel-bundler/lightningcss/releases/tag/v1.20.0
---
 pkgs/development/tools/lightningcss/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/lightningcss/default.nix b/pkgs/development/tools/lightningcss/default.nix
index 132faaa4aeee..4a5b040ab990 100644
--- a/pkgs/development/tools/lightningcss/default.nix
+++ b/pkgs/development/tools/lightningcss/default.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "lightningcss";
-  version = "1.19.0";
+  version = "1.20.0";
 
   src = fetchFromGitHub {
     owner = "parcel-bundler";
     repo = "lightningcss";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-ncZ1tof8InP+8KLTQ2YOwaD/liwU1LNZkllBm53VYNo=";
+    sha256 = "zy1kV53ZvgMbQL5skBCmqRezooyzvv90YAIAkLmuMKc=";
   };
 
-  cargoHash = "sha256-xxR80iizEej1vAzItaoqQnJDZ62dxPOeEdaUpgqhG7I=";
+  cargoHash = "sha256-QL7O84Y6yaHL4UEbnfL8jLXH/Q6Ba4RC1NLq40Y3XDk=";
 
   buildFeatures = [
     "cli"
