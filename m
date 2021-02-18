From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] cleanup description
Date: Thu, 18 Feb 2021 13:08:25 +0000
Message-ID: <113597.patch.dc4ae565b8a4@nixpkgs.nixlore.dev>
In-Reply-To: <113597@nixpkgs.nixlore.dev>
References: <113597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113597/commits/dc4ae565b8a4fc294559cb65736945d9053aacba
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/packageurl-python/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/packageurl-python/default.nix b/pkgs/development/python-modules/packageurl-python/default.nix
index 3b87f6ea40c3..8199baaeb772 100644
--- a/pkgs/development/python-modules/packageurl-python/default.nix
+++ b/pkgs/development/python-modules/packageurl-python/default.nix
@@ -10,7 +10,7 @@ buildPythonPackage rec {
   };
 
   meta = with lib; {
-    description = "A parser and builder for purl aka. Package URLs for Python 2 and 3.";
+    description = "A parser and builder for purl aka 'Package URLs' for Python 2 and 3.";
     homepage = "https://github.com/package-url/packageurl-python";
     license = licenses.mit;
     maintainers = with maintainers; [ armijnhemel ];
