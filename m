From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.sagemaker: 2.57.0 -> 2.59.3.post0
Date: Thu, 23 Sep 2021 07:37:15 +0000
Message-ID: <139110.patch.60f5a0bf14e0@nixpkgs.nixlore.dev>
In-Reply-To: <139110@nixpkgs.nixlore.dev>
References: <139110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139110/commits/60f5a0bf14e0170c6f69a6d10b3c6a1b8586604d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sagemaker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sagemaker/default.nix b/pkgs/development/python-modules/sagemaker/default.nix
index 23fa728a78a0..cc6df2115ba5 100644
--- a/pkgs/development/python-modules/sagemaker/default.nix
+++ b/pkgs/development/python-modules/sagemaker/default.nix
@@ -16,11 +16,11 @@
 
 buildPythonPackage rec {
   pname = "sagemaker";
-  version = "2.57.0";
+  version = "2.59.3.post0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "b03b340fe54f91b0533d3ce19d5b7fdf403da21b5befab70a9915466e48f6e75";
+    sha256 = "0cffa6bbbcba497582fb8c4b643805dcec9413e294d3598d5aeefc0fe00a529f";
   };
 
   pythonImportsCheck = [
