From: "Jochen Kiemes" <jochen@kiemes.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] wg-netmanager: 0.4.0 -> 0.4.1
Date: Sat, 15 Jan 2022 22:07:52 +0000
Message-ID: <155149.patch.5d7bdd62503d@nixpkgs.nixlore.dev>
In-Reply-To: <155149@nixpkgs.nixlore.dev>
References: <155149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155149/commits/5d7bdd62503d669e967b696360add0a99a094ea7
X-GitHub-Login: gin66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/wg-netmanager/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/wg-netmanager/default.nix b/pkgs/tools/networking/wg-netmanager/default.nix
index 4ef02ece6e94..e678a836c56f 100644
--- a/pkgs/tools/networking/wg-netmanager/default.nix
+++ b/pkgs/tools/networking/wg-netmanager/default.nix
@@ -2,17 +2,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wg-netmanager";
-  version = "0.4.0";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "gin66";
     repo = "wg_netmanager";
     rev = "wg_netmanager-v${version}";
-    sha256 = "4tWJJLSHBDUofnkOWa89P1Ga9jKWS3hn+LnfAnnnxtw=";
+    sha256 = "AAtSSBz2zGLIEpcEMbe1mfYZikiaYEI+6KeSL5n54PE=";
   };
 
   # related to the Cargo.lock file
-  cargoSha256 = "NN1dKESyPPLAUgSt8KtcaOEhkyaw0GhlgCmNh28Ikew=";
+  cargoSha256 = "17k83QkQDq5uRCRADRLD2Q7pv7yES20lpms/N/UK+BM=";
 
   buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
 
