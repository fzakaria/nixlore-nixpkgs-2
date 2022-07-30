From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbfmt: 0.1.1 -> 0.1.1-2
Date: Sat, 30 Jul 2022 03:51:16 +0000
Message-ID: <183882.patch.56e62ed20697@nixpkgs.nixlore.dev>
In-Reply-To: <183882@nixpkgs.nixlore.dev>
References: <183882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183882/commits/56e62ed20697432b00a26e2fde7d8eb2380afac1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/cbfmt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/cbfmt/default.nix b/pkgs/development/tools/cbfmt/default.nix
index 2a11ab5ca41b..a9b444097ac4 100644
--- a/pkgs/development/tools/cbfmt/default.nix
+++ b/pkgs/development/tools/cbfmt/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cbfmt";
-  version = "0.1.1";
+  version = "0.1.1-2";
 
   src = fetchFromGitHub {
     owner = "lukas-reineke";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-cTX7eBcEZiTJm3b1d2Mwu7NdbtHjeF+dkc3YMede0cQ=";
+    sha256 = "sha256-wGMa3hJ3LUCh6YIdTq+7Bl37v40vCZpNFdviE23X/YI=";
   };
 
-  cargoSha256 = "sha256-vEInZplfgrM4gD5wPATl7j5iTo9pSstElfd0Lq9giJw=";
+  cargoSha256 = "sha256-mWJKolWd6nf8OsU4BU2CituARImyC0E0y7851Q0OLN8=";
 
   passthru.tests.version = testers.testVersion {
     package = cbfmt;
