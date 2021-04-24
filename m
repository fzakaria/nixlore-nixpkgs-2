From: "Axel Forsman" <axelsfor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] Take buildPythonPackage as input directly
Date: Sat, 24 Apr 2021 12:48:09 +0000
Message-ID: <120525.patch.0d29caacbc04@nixpkgs.nixlore.dev>
In-Reply-To: <120525@nixpkgs.nixlore.dev>
References: <120525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120525/commits/0d29caacbc04a601c1cb0c20abdd3ae0fdf865f1
X-GitHub-Login: axelf4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gurobipy/linux.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gurobipy/linux.nix b/pkgs/development/python-modules/gurobipy/linux.nix
index 61b023bae215..74ba08e3de78 100644
--- a/pkgs/development/python-modules/gurobipy/linux.nix
+++ b/pkgs/development/python-modules/gurobipy/linux.nix
@@ -1,6 +1,6 @@
-{ python, gurobi }:
+{ buildPythonPackage, python, gurobi }:
 
-python.pkgs.buildPythonPackage {
+buildPythonPackage {
   pname = "gurobipy";
   version = "9.1.2";
   src = gurobi.src;
