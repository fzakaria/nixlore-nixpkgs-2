From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patatt: 0.4.9 -> 0.5.0
Date: Sat, 02 Jul 2022 21:32:11 +0000
Message-ID: <179955.patch.ccf802df3145@nixpkgs.nixlore.dev>
In-Reply-To: <179955@nixpkgs.nixlore.dev>
References: <179955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179955/commits/ccf802df3145f2cf2041fee0c80034a8790a46e1
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/patatt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/patatt/default.nix b/pkgs/development/tools/patatt/default.nix
index fce4f5063763..d4925778aaba 100644
--- a/pkgs/development/tools/patatt/default.nix
+++ b/pkgs/development/tools/patatt/default.nix
@@ -2,11 +2,11 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "patatt";
-  version = "0.4.9";
+  version = "0.5.0";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "sha256-qHhNxgP43vBSjrHp2Ygzq5J/f6YyBD4VDTp9S1ud6zo=";
+    sha256 = "sha256-OUDu98f3CPI/hezdcIA2ndSOfCscVthuhkqq2jr9jXo=";
   };
 
   propagatedBuildInputs = with python3Packages; [
