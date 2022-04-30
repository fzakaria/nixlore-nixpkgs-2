From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.can: fix homepage
Date: Sat, 30 Apr 2022 00:28:44 +0000
Message-ID: <170954.patch.a4ba09ac5dc4@nixpkgs.nixlore.dev>
In-Reply-To: <170954@nixpkgs.nixlore.dev>
References: <170954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170954/commits/a4ba09ac5dc4e77a7c40d535eaabf92f9e1b1a03
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/can/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/can/default.nix b/pkgs/development/python-modules/can/default.nix
index 8e7a8b7ea0e8..f0b221e5adff 100644
--- a/pkgs/development/python-modules/can/default.nix
+++ b/pkgs/development/python-modules/can/default.nix
@@ -73,7 +73,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "CAN support for Python";
-    homepage = "python-can.readthedocs.io";
+    homepage = "https://python-can.readthedocs.io";
     license = licenses.lgpl3Only;
     maintainers = with maintainers; [ fab sorki ];
   };
