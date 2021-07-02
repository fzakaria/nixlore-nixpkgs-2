From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lighthouse-ethereum: 2.0.0 -> 2.0.2 (pre release)
Date: Fri, 02 Jul 2021 12:05:40 +0000
Message-ID: <128984.patch.75a850f80a5d@nixpkgs.nixlore.dev>
In-Reply-To: <128984@nixpkgs.nixlore.dev>
References: <128984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128984/commits/75a850f80a5d2bf5f9a331f81e089d0483c48daa
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/lighthouse/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
index 3b4662d79ab0..8d70277c1a0e 100644
--- a/pkgs/applications/blockchains/lighthouse/default.nix
+++ b/pkgs/applications/blockchains/lighthouse/default.nix
@@ -28,13 +28,13 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "lighthouse";
-  version = "2.0.0";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "sigp";
     repo = "lighthouse";
-    rev = "v${version}";
-    sha256 = "01p24xcxf8z0d3krpx6k1q1gp25yvqh2pcq9q197fd09vw4bh0pl";
+    rev = "1790010260a7ce90a29af7267831d28ca3f7a576";
+    sha256 = "11k9dfinfjffwqvhz2jfpjbxhma0ac3r0w2cv5k64d1n5d1gilpk";
   };
 
   postPatch = ''
@@ -69,7 +69,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoBuildFlags = [ "--features" "${lib.optionalString portable "portable,"}" ];
 
-  cargoSha256 = "1ihxrjrxv8ipjis9i20hcd1xaspblxw3rh5phpfzgbgbkhpaqn35";
+  cargoSha256 = "19n12cz9cnmhlqim4f92l8nhnylz7ha7jxl4w5yh6lqqva5lg8li";
 
   checkFlags = [
     # these want internet access, disable them
