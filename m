From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.validators: change license to MIT
Date: Thu, 10 Aug 2023 13:55:47 +0000
Message-ID: <248359.patch.122c494cb8c2@nixpkgs.nixlore.dev>
In-Reply-To: <248359@nixpkgs.nixlore.dev>
References: <248359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248359/commits/122c494cb8c24118b361d523c139e6e11310c212
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/validators/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/validators/default.nix b/pkgs/development/python-modules/validators/default.nix
index 40c4b0b1fc98..322654d2d944 100644
--- a/pkgs/development/python-modules/validators/default.nix
+++ b/pkgs/development/python-modules/validators/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
     description = "Python Data Validation for Humans";
     homepage = "https://github.com/kvesteri/validators";
     changelog = "https://github.com/python-validators/validators/blob/${version}/CHANGES.md";
-    license = licenses.bsd3;
+    license = licenses.mit;
     maintainers = [ ];
   };
 }
