From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] license-generator: 0.8.1 -> 0.8.2
Date: Sat, 11 Feb 2023 14:23:28 +0000
Message-ID: <215834.patch.ec199302a92c@nixpkgs.nixlore.dev>
In-Reply-To: <215834@nixpkgs.nixlore.dev>
References: <215834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215834/commits/ec199302a92c094219f58b1356e9f89838faa591
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/license-generator/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/license-generator/default.nix b/pkgs/tools/misc/license-generator/default.nix
index b880c66f971c..0873d1d87b34 100644
--- a/pkgs/tools/misc/license-generator/default.nix
+++ b/pkgs/tools/misc/license-generator/default.nix
@@ -2,14 +2,14 @@
 
 rustPlatform.buildRustPackage rec {
     pname = "license-generator";
-    version = "0.8.1";
+    version = "0.8.2";
 
     src = fetchCrate {
       inherit pname version;
-      sha256 = "sha256-ZVhsbaJJ9WBcQPx2yikIAQJeBXwC6ZAJkfCRmokNV3I=";
+      sha256 = "sha256-Fno29u4lj/2ASLqfl1h+y27f0Mpiw1ET4xUAScEkYrI=";
     };
 
-    cargoSha256 = "sha256-Yh9q/aYHXUF2eIFpJ7ccgeyIO5mQMgRDCNr+ZyS166Y=";
+    cargoHash = "sha256-DgvjJOxoN5FtUa5bKAtBT95vOZK17SZrnwCZHUQrql4=";
 
     meta = with lib; {
       description = "Command-line tool for generating license files";
