From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.troposphere: add changelog to meta
Date: Thu, 22 Dec 2022 15:26:34 +0000
Message-ID: <207280.patch.da2a34a3d913@nixpkgs.nixlore.dev>
In-Reply-To: <207280@nixpkgs.nixlore.dev>
References: <207280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207280/commits/da2a34a3d9136deb2918822af12b77a98543e5f2
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/troposphere/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/troposphere/default.nix b/pkgs/development/python-modules/troposphere/default.nix
index 5f22ba776075..a22028fcbfd6 100644
--- a/pkgs/development/python-modules/troposphere/default.nix
+++ b/pkgs/development/python-modules/troposphere/default.nix
@@ -13,6 +13,7 @@
 buildPythonPackage rec {
   pname = "troposphere";
   version = "4.2.0";
+  format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
@@ -48,5 +49,6 @@ buildPythonPackage rec {
     maintainers = with maintainers; [ jlesquembre ];
     license = licenses.bsd2;
     homepage = "https://github.com/cloudtools/troposphere";
+    changelog = "https://github.com/cloudtools/troposphere/blob/${version}/CHANGELOG.rst";
   };
 }
