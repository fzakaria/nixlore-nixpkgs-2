From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/66] python39Packages.compreffor: add maintainer
Date: Sat, 29 Jan 2022 00:57:34 +0000
Message-ID: <157215.patch.9f2d73a5af9d@nixpkgs.nixlore.dev>
In-Reply-To: <157215@nixpkgs.nixlore.dev>
References: <157215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157215/commits/9f2d73a5af9d696208a85b0f36ffaf3c7bec9408
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/compreffor/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/compreffor/default.nix b/pkgs/development/python-modules/compreffor/default.nix
index 0d9bfe4fc59b..942773902583 100644
--- a/pkgs/development/python-modules/compreffor/default.nix
+++ b/pkgs/development/python-modules/compreffor/default.nix
@@ -40,5 +40,6 @@ buildPythonPackage rec {
     description = "CFF table subroutinizer for FontTools";
     homepage = "https://github.com/googlefonts/compreffor";
     license = licenses.asl20;
+    maintainers = with maintainers; [ jtojnar ];
   };
 }
