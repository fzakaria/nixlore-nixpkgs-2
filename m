From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.pip-tools: 6.6.1 -> 6.6.2
Date: Tue, 24 May 2022 06:42:39 +0000
Message-ID: <174241.patch.0cfd23c34ee0@nixpkgs.nixlore.dev>
In-Reply-To: <174241@nixpkgs.nixlore.dev>
References: <174241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174241/commits/0cfd23c34ee05322c0ccad06dc4e91365c65ef70
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pip-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
index 2b079c8f00e3..ab48eb3e37b6 100644
--- a/pkgs/development/python-modules/pip-tools/default.nix
+++ b/pkgs/development/python-modules/pip-tools/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "pip-tools";
-  version = "6.6.1";
+  version = "6.6.2";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-Y04+jUcHJXwAQxPRap1sFMHOlNPA+h+Tw40mRAHy5PI=";
+    sha256 = "sha256-9jhQOp932Y2afXJYSxUI0/gu0Bm4+rJPTlrQeMG4yV4=";
   };
 
   checkInputs = [
