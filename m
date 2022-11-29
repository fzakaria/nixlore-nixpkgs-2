From: "Philippe Schaaf" <philippe.schaaf@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] rm code comment
Date: Tue, 29 Nov 2022 12:49:12 +0000
Message-ID: <203592.patch.c3c12777b155@nixpkgs.nixlore.dev>
In-Reply-To: <203592@nixpkgs.nixlore.dev>
References: <203592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203592/commits/c3c12777b155337effeaa40832fccdbad690b956
X-GitHub-Login: snpschaaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Philippe Schaaf <philippe.schaaf@secunet.com>
---
 pkgs/development/python-modules/mkdocs-material/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/mkdocs-material/default.nix b/pkgs/development/python-modules/mkdocs-material/default.nix
index 37d1c52050fc..b6796a88dc3d 100644
--- a/pkgs/development/python-modules/mkdocs-material/default.nix
+++ b/pkgs/development/python-modules/mkdocs-material/default.nix
@@ -22,7 +22,6 @@ in
 buildPythonPackage {
   inherit pname version;
   format = "pyproject";
-  # format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
