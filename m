From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.xlsx2csv: 0.8.0 -> 0.8.1
Date: Thu, 12 Jan 2023 15:39:59 +0000
Message-ID: <210374.patch.f5f2b39cdbcf@nixpkgs.nixlore.dev>
In-Reply-To: <210374@nixpkgs.nixlore.dev>
References: <210374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210374/commits/f5f2b39cdbcf3b84e3dbb5ddecffe403f589a939
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xlsx2csv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xlsx2csv/default.nix b/pkgs/development/python-modules/xlsx2csv/default.nix
index 21a40f0c35f3..7cf71eabdb81 100644
--- a/pkgs/development/python-modules/xlsx2csv/default.nix
+++ b/pkgs/development/python-modules/xlsx2csv/default.nix
@@ -6,12 +6,12 @@
 
 buildPythonPackage rec {
   pname = "xlsx2csv";
-  version = "0.8.0";
+  version = "0.8.1";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-LCaOUJt3ZspKJPLzYwLpGHBcXq0vzeP0vV8cphUvfiw=";
+    sha256 = "sha256-fs1tK8JCby5DL0/awSIR4ZdtPLtl+QM+Htpl7dogReM=";
   };
 
   nativeBuildInputs = [
