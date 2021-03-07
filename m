From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/79] pythonPackages.pyproj: add empty maintainer
Date: Sun, 07 Mar 2021 21:01:43 +0000
Message-ID: <115365.patch.9f7af5e331e3@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/9f7af5e331e3d90ebcc2d7a819c3154395623604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyproj/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyproj/default.nix b/pkgs/development/python-modules/pyproj/default.nix
index 1a45d664ab15..ec3eaedeabe4 100644
--- a/pkgs/development/python-modules/pyproj/default.nix
+++ b/pkgs/development/python-modules/pyproj/default.nix
@@ -59,5 +59,6 @@ buildPythonPackage rec {
     description = "Python interface to PROJ.4 library";
     homepage = "https://github.com/jswhit/pyproj";
     license = with lib.licenses; [ isc ];
+    maintainers = [ ];
   };
 }
