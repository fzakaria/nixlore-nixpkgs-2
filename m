From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.easygui: use README.md
Date: Sun, 03 Apr 2022 02:31:34 +0000
Message-ID: <166990.patch.3821355aebb5@nixpkgs.nixlore.dev>
In-Reply-To: <166990@nixpkgs.nixlore.dev>
References: <166990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166990/commits/3821355aebb50d962d65384a80afe0124806b757
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/easygui/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/easygui/default.nix b/pkgs/development/python-modules/easygui/default.nix
index ce4d99e45177..7749c246e146 100644
--- a/pkgs/development/python-modules/easygui/default.nix
+++ b/pkgs/development/python-modules/easygui/default.nix
@@ -9,10 +9,6 @@ buildPythonPackage rec {
     sha256 = "sha256-1lP/ee4fQvY7WgkPL5jOAjNdhq2JY7POJmGAXK/pmgQ=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py --replace README.md README.txt
-  '';
-
   propagatedBuildInputs = [
     tkinter
   ];
