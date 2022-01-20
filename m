From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.oci: 2.53.1 -> 2.54.1
Date: Thu, 20 Jan 2022 04:20:20 +0000
Message-ID: <155784.patch.17b2ab742f1d@nixpkgs.nixlore.dev>
In-Reply-To: <155784@nixpkgs.nixlore.dev>
References: <155784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155784/commits/17b2ab742f1da3fbc86e8cf19fc41bd655b64683
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oci/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oci/default.nix b/pkgs/development/python-modules/oci/default.nix
index 2278133582c6..5f8f1a8a2f5a 100644
--- a/pkgs/development/python-modules/oci/default.nix
+++ b/pkgs/development/python-modules/oci/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "oci";
-  version = "2.53.1";
+  version = "2.54.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "oracle";
     repo = "oci-python-sdk";
     rev = "v${version}";
-    hash = "sha256-TnLKT/F36jHEfT9K6DFM2GmPRccXz1GJWIF+EEQYRls=";
+    hash = "sha256-Jo3Hjy9xfJWTNe49Lmv6DTxxK6MKGFSpubHSOB6NY9M=";
   };
 
   propagatedBuildInputs = [
