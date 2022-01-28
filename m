From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.unidiff: 0.7.0 -> 0.7.1
Date: Fri, 28 Jan 2022 14:53:12 +0000
Message-ID: <157152.patch.f28ac6ac03d7@nixpkgs.nixlore.dev>
In-Reply-To: <157152@nixpkgs.nixlore.dev>
References: <157152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157152/commits/f28ac6ac03d7d003fa1c3ab70b9c5376cb0bcba0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/unidiff/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unidiff/default.nix b/pkgs/development/python-modules/unidiff/default.nix
index 7dfd5c9d276a..9d1eae5d0f38 100644
--- a/pkgs/development/python-modules/unidiff/default.nix
+++ b/pkgs/development/python-modules/unidiff/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "unidiff";
-  version = "0.7.0";
+  version = "0.7.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "91bb13b4969514a400679d9ae5e29a6ffad85346087677f8b5e2e036af817447";
+    sha256 = "00fa7b9f36460da0bd0332750eda494cb5146d71bdc8c1dc759c460b52a94fd5";
   };
 
   pythonImportsCheck = [ "unidiff" ];
