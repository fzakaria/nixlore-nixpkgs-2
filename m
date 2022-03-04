From: "P. R. d. O" <d.ol.rod@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pbr: 5.8.0 -> 5.8.1
Date: Fri, 04 Mar 2022 03:24:54 +0000
Message-ID: <162705.patch.d50dfe92b8c8@nixpkgs.nixlore.dev>
In-Reply-To: <162705@nixpkgs.nixlore.dev>
References: <162705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162705/commits/d50dfe92b8c8a154ee531dfdf08329d2bbc2d85e
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pbr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pbr/default.nix b/pkgs/development/python-modules/pbr/default.nix
index 8775faa53c24..7a03226b4dde 100644
--- a/pkgs/development/python-modules/pbr/default.nix
+++ b/pkgs/development/python-modules/pbr/default.nix
@@ -7,11 +7,11 @@
 
 buildPythonPackage rec {
   pname = "pbr";
-  version = "5.8.0";
+  version = "5.8.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "672d8ebee84921862110f23fcec2acea191ef58543d34dfe9ef3d9f13c31cddf";
+    sha256 = "sha256-ZrxaNJEvQIuzklvyEjHLb1kgYme39j81A++GXBopLiU=";
   };
 
   propagatedBuildInputs = [ setuptools ];
