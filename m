From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_lightningcss:_1.20.0_=E2=86=92_1.21.0?=
Date: Wed, 07 Jun 2023 10:12:16 +0000
Message-ID: <236429.patch.700f91a9d5fa@nixpkgs.nixlore.dev>
In-Reply-To: <236429@nixpkgs.nixlore.dev>
References: <236429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236429/commits/700f91a9d5faaf8884e2e2792399f3445c34b547
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/parcel-bundler/lightningcss/releases/tag/v1.21.0
---
 pkgs/development/tools/lightningcss/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/lightningcss/default.nix b/pkgs/development/tools/lightningcss/default.nix
index 4a5b040ab990..7993cb3adea1 100644
--- a/pkgs/development/tools/lightningcss/default.nix
+++ b/pkgs/development/tools/lightningcss/default.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "lightningcss";
-  version = "1.20.0";
+  version = "1.21.0";
 
   src = fetchFromGitHub {
     owner = "parcel-bundler";
     repo = "lightningcss";
     rev = "refs/tags/v${version}";
-    sha256 = "zy1kV53ZvgMbQL5skBCmqRezooyzvv90YAIAkLmuMKc=";
+    sha256 = "ECBW0fXX7RrsnBrClwbFIa1i9GfqaYJXIP0zm68Ds84=";
   };
 
-  cargoHash = "sha256-QL7O84Y6yaHL4UEbnfL8jLXH/Q6Ba4RC1NLq40Y3XDk=";
+  cargoHash = "sha256-Y7aLtsnInNnh5p5keBHrfFlIi7F1tRasDmX4BFLLicU=";
 
   buildFeatures = [
     "cli"
