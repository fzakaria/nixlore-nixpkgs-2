From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.pg8000: 1.16.6 -> 1.17.0
Date: Thu, 11 Feb 2021 06:56:02 +0000
Message-ID: <112727.patch.5f1696c16871@nixpkgs.nixlore.dev>
In-Reply-To: <112727@nixpkgs.nixlore.dev>
References: <112727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112727/commits/5f1696c1687190aec69d4d3736f140af23c17ea0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pg8000/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pg8000/default.nix b/pkgs/development/python-modules/pg8000/default.nix
index 9f9bb1702a90..cb0cf4740484 100644
--- a/pkgs/development/python-modules/pg8000/default.nix
+++ b/pkgs/development/python-modules/pg8000/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "pg8000";
-  version = "1.16.6";
+  version = "1.17.0";
 
   disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "8fc1e6a62ccb7c9830f1e7e9288e2d20eaf373cc8875b5c55b7d5d9b7717be91";
+    sha256 = "14198c5afeb289106e40ee6e5e4c0529c5369939f6ca588a028b371a75fe20dd";
   };
 
   propagatedBuildInputs = [ passlib scramp ];
