From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.tempest: 28.0.0 -> 29.0.0
Date: Thu, 23 Sep 2021 07:53:45 +0000
Message-ID: <139112.patch.5efd58cbe03a@nixpkgs.nixlore.dev>
In-Reply-To: <139112@nixpkgs.nixlore.dev>
References: <139112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139112/commits/5efd58cbe03aee6cbaa1c39d9a967bc675f9412a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tempest/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
index 760c9fd5e3d2..c85e4f5b29fe 100644
--- a/pkgs/development/python-modules/tempest/default.nix
+++ b/pkgs/development/python-modules/tempest/default.nix
@@ -29,11 +29,11 @@
 
 buildPythonApplication rec {
   pname = "tempest";
-  version = "28.0.0";
+  version = "29.0.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "24fcc0baa2044454b17b6b4aa2b1b19682cf95eb92ca38a2f289d3cbc488b170";
+    sha256 = "2045963560f91241c56940af741f081e59212c65c9867dfcdabfe07f9dd4d255";
   };
 
   propagatedBuildInputs = [
