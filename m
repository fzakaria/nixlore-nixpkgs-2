From: "Angus Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pbr: 5.6.0 -> 5.7.0
Date: Mon, 08 Nov 2021 11:10:49 +0000
Message-ID: <145063.patch.40aefa6c130d@nixpkgs.nixlore.dev>
In-Reply-To: <145063@nixpkgs.nixlore.dev>
References: <145063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145063/commits/40aefa6c130d584cb2b2978589a09ba63818c62a
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pbr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pbr/default.nix b/pkgs/development/python-modules/pbr/default.nix
index 77e8d5c210a2..d9887b626afa 100644
--- a/pkgs/development/python-modules/pbr/default.nix
+++ b/pkgs/development/python-modules/pbr/default.nix
@@ -7,11 +7,11 @@
 
 buildPythonPackage rec {
   pname = "pbr";
-  version = "5.6.0";
+  version = "5.7.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "42df03e7797b796625b1029c0400279c7c34fd7df24a7d7818a1abb5b38710dd";
+    sha256 = "1dvkqixz227bhhk7c9r2bwcm7kmkfqyxw1bkha0jf3z88laclla6";
   };
 
   propagatedBuildInputs = [ setuptools ];
