From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.umap-learn: 0.5.2 -> unstable-2022-04-11
Date: Mon, 11 Apr 2022 08:25:40 +0000
Message-ID: <168245.patch.d68048dc234d@nixpkgs.nixlore.dev>
In-Reply-To: <168245@nixpkgs.nixlore.dev>
References: <168245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168245/commits/d68048dc234d3ff71608e966dfa95bb636531921
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/umap-learn/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/umap-learn/default.nix b/pkgs/development/python-modules/umap-learn/default.nix
index 91e8512d18d1..7dbb3dafc53f 100644
--- a/pkgs/development/python-modules/umap-learn/default.nix
+++ b/pkgs/development/python-modules/umap-learn/default.nix
@@ -15,13 +15,14 @@
 
 buildPythonPackage rec {
   pname = "umap-learn";
-  version = "0.5.2";
+  # asked for new release in https://github.com/lmcinnes/umap/issues/852
+  version = "unstable-2022-04-11";
 
   src = fetchFromGitHub {
     owner = "lmcinnes";
     repo = "umap";
-    rev = version;
-    sha256 = "sha256-JfYuuE1BP+HdiEl7l01sZ/XXlEwHyAsLjK9nqhRd/3o=";
+    rev = "300cbba82e48fcccc12f68a93521b7d14415be74";
+    sha256 = "sha256-SBUyIqUHbMJx6Rdprycj/6WEtg1fVOYGXXOzQQJ0fc8=";
   };
 
   propagatedBuildInputs = [
