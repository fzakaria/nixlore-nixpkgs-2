From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] packageurl: fix description
Date: Thu, 18 Feb 2021 13:08:27 +0000
Message-ID: <113597.patch.7a9e93d211d3@nixpkgs.nixlore.dev>
In-Reply-To: <113597@nixpkgs.nixlore.dev>
References: <113597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113597/commits/7a9e93d211d3fbdade30faf6b6b03e9a53c813ee
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/packageurl-python/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/packageurl-python/default.nix b/pkgs/development/python-modules/packageurl-python/default.nix
index 8199baaeb772..163a016c361c 100644
--- a/pkgs/development/python-modules/packageurl-python/default.nix
+++ b/pkgs/development/python-modules/packageurl-python/default.nix
@@ -10,7 +10,7 @@ buildPythonPackage rec {
   };
 
   meta = with lib; {
-    description = "A parser and builder for purl aka 'Package URLs' for Python 2 and 3.";
+    description = "Python parser and builder for package URLs";
     homepage = "https://github.com/package-url/packageurl-python";
     license = licenses.mit;
     maintainers = with maintainers; [ armijnhemel ];
