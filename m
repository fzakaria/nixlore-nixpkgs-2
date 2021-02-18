From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] add maintainer
Date: Thu, 18 Feb 2021 13:08:23 +0000
Message-ID: <113597.patch.3a16ca39ea4e@nixpkgs.nixlore.dev>
In-Reply-To: <113597@nixpkgs.nixlore.dev>
References: <113597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113597/commits/3a16ca39ea4efdc39a98fb9538db6bd1b8483917
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/packageurl-python/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/packageurl-python/default.nix b/pkgs/development/python-modules/packageurl-python/default.nix
index 40fef26d24a7..3b87f6ea40c3 100644
--- a/pkgs/development/python-modules/packageurl-python/default.nix
+++ b/pkgs/development/python-modules/packageurl-python/default.nix
@@ -13,5 +13,6 @@ buildPythonPackage rec {
     description = "A parser and builder for purl aka. Package URLs for Python 2 and 3.";
     homepage = "https://github.com/package-url/packageurl-python";
     license = licenses.mit;
+    maintainers = with maintainers; [ armijnhemel ];
   };
 }
