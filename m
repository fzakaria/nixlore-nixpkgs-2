From: "Nicolai Kellerer" <nicolai@kellerer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.numpy: set license to bsd3
Date: Thu, 22 Oct 2020 13:26:46 +0000
Message-ID: <101372.patch.0e0f40463918@nixpkgs.nixlore.dev>
In-Reply-To: <101372@nixpkgs.nixlore.dev>
References: <101372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101372/commits/0e0f404639186c4c768acc0c699aad9c543864eb
X-GitHub-Login: nbke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpy/1.16.nix    | 1 +
 pkgs/development/python-modules/numpy/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/numpy/1.16.nix b/pkgs/development/python-modules/numpy/1.16.nix
index 6fa77d8fa907..ab4991cad145 100644
--- a/pkgs/development/python-modules/numpy/1.16.nix
+++ b/pkgs/development/python-modules/numpy/1.16.nix
@@ -92,6 +92,7 @@ in buildPythonPackage rec {
   meta = {
     description = "Scientific tools for Python";
     homepage = "https://numpy.org/";
+    license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fridh ];
   };
 }
diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index 1e4885845784..9ae63b119d69 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -95,6 +95,7 @@ in buildPythonPackage rec {
   meta = {
     description = "Scientific tools for Python";
     homepage = "https://numpy.org/";
+    license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fridh ];
   };
 }
