From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yamllint: 1.25.0 -> 1.26.0
Date: Wed, 10 Mar 2021 08:04:58 +0000
Message-ID: <115721.patch.1e33f6ffbd3e@nixpkgs.nixlore.dev>
In-Reply-To: <115721@nixpkgs.nixlore.dev>
References: <115721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115721/commits/1e33f6ffbd3e8b73e8f1b4a7cf6080521c7b6ec9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yamllint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yamllint/default.nix b/pkgs/development/python-modules/yamllint/default.nix
index 13545c0430d1..23a80808afaf 100644
--- a/pkgs/development/python-modules/yamllint/default.nix
+++ b/pkgs/development/python-modules/yamllint/default.nix
@@ -3,11 +3,11 @@
 
 buildPythonPackage rec {
   pname = "yamllint";
-  version = "1.25.0";
+  version = "1.26.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "b1549cbe5b47b6ba67bdeea31720f5c51431a4d0c076c1557952d841f7223519";
+    sha256 = "sha256-sOTImYXH9fhFHC64xn2ATRCsE6Sr4DHL9JvfNGXQEIc=";
   };
 
   checkInputs = [ nose ];
