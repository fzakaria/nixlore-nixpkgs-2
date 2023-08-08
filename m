From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wasmer: 4.1.1 -> 4.1.2
Date: Tue, 08 Aug 2023 02:13:37 +0000
Message-ID: <247847.patch.66a5b626e152@nixpkgs.nixlore.dev>
In-Reply-To: <247847@nixpkgs.nixlore.dev>
References: <247847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247847/commits/66a5b626e152f8ba47b24d713e2885656758a365
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wasmerio/wasmer/compare/refs/tags/v4.1.1...v4.1.2
---
 pkgs/development/interpreters/wasmer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/wasmer/default.nix b/pkgs/development/interpreters/wasmer/default.nix
index 2ee833136af9..266e64f3c57f 100644
--- a/pkgs/development/interpreters/wasmer/default.nix
+++ b/pkgs/development/interpreters/wasmer/default.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wasmer";
-  version = "4.1.1";
+  version = "4.1.2";
 
   src = fetchFromGitHub {
     owner = "wasmerio";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-862XDe/kmqlInu6bBvAsuR+6nYZ2Bsg+CApl1z0Epzo=";
+    hash = "sha256-GmoRcZHRbSlsplF6XOnHsDiC+cvLE8XpD1W+a5PV+lo=";
   };
 
-  cargoHash = "sha256-mDTFJwQ4ONQXJGg54w0P2HUBzNjgeq+i/nFI952Ozow=";
+  cargoHash = "sha256-f0M2sm5zOesLhPbmiGFAQ/+AgkvCmRjC1L1sgZ/porA=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
