From: "Holger Peters" <holger.peters@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fix sha256
Date: Sat, 10 Apr 2021 10:42:31 +0000
Message-ID: <119007.patch.31edfb4d2e08@nixpkgs.nixlore.dev>
In-Reply-To: <119007@nixpkgs.nixlore.dev>
References: <119007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119007/commits/31edfb4d2e08056e38ba62ade48d102ad47e6f5d
X-GitHub-Login: HolgerPeters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyramid_tm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyramid_tm/default.nix b/pkgs/development/python-modules/pyramid_tm/default.nix
index 8d263dfec0e0..1350c9f1d5cf 100644
--- a/pkgs/development/python-modules/pyramid_tm/default.nix
+++ b/pkgs/development/python-modules/pyramid_tm/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "d176792a50eb015d7865b44bd9b24a7bd0489fa9a5cebbd17b9e05048cef9014";
+    sha256 = "5fd6d4ac9181a65ec54e5b280229ed6d8b3ed6a8f5a0bcff05c572751f086533";
   };
 
   propagatedBuildInputs = [ pyramid transaction setuptools ];
