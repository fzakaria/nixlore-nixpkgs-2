From: "Jochen Kiemes" <jochen@kiemes.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] wg-netmanager: 0.3.13->0.4.0
Date: Sat, 15 Jan 2022 22:07:51 +0000
Message-ID: <155149.patch.d1e382d25fce@nixpkgs.nixlore.dev>
In-Reply-To: <155149@nixpkgs.nixlore.dev>
References: <155149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155149/commits/d1e382d25fce4c4ebe9ee6c1d35c3f0fcc87af54
X-GitHub-Login: gin66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/wg-netmanager/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/wg-netmanager/default.nix b/pkgs/tools/networking/wg-netmanager/default.nix
index d245b03bc2a7..4ef02ece6e94 100644
--- a/pkgs/tools/networking/wg-netmanager/default.nix
+++ b/pkgs/tools/networking/wg-netmanager/default.nix
@@ -2,17 +2,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wg-netmanager";
-  version = "0.3.13";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "gin66";
     repo = "wg_netmanager";
     rev = "wg_netmanager-v${version}";
-    sha256 = "x+94GSA4HXwpwlpqT+nYGOlS1lhW6Q9NRgmfj3pUjrs=";
+    sha256 = "4tWJJLSHBDUofnkOWa89P1Ga9jKWS3hn+LnfAnnnxtw=";
   };
 
   # related to the Cargo.lock file
-  cargoSha256 = "I0Mz2nh9letGdTcWWsSfXHY/4y0zmLvZwLvUopOf5Sk=";
+  cargoSha256 = "NN1dKESyPPLAUgSt8KtcaOEhkyaw0GhlgCmNh28Ikew=";
 
   buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
 
