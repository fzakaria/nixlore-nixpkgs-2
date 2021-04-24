From: "Axel Forsman" <axelsfor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] Add missing "lib" input
Date: Sat, 24 Apr 2021 12:48:14 +0000
Message-ID: <120525.patch.88ffa594ebbd@nixpkgs.nixlore.dev>
In-Reply-To: <120525@nixpkgs.nixlore.dev>
References: <120525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120525/commits/88ffa594ebbd3ee5a34d4a4e45809f994c9593b2
X-GitHub-Login: axelf4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gurobipy/linux.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gurobipy/linux.nix b/pkgs/development/python-modules/gurobipy/linux.nix
index db0e86929fac..8b9a785279d8 100644
--- a/pkgs/development/python-modules/gurobipy/linux.nix
+++ b/pkgs/development/python-modules/gurobipy/linux.nix
@@ -1,4 +1,4 @@
-{ buildPythonPackage, python, gurobi }:
+{ lib, buildPythonPackage, python, gurobi }:
 
 buildPythonPackage {
   pname = "gurobipy";
