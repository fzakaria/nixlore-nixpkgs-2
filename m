From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zamg: 0.6.0 -> 0.6.1
Date: Mon, 14 Dec 2026 03:29:30 +0000
Message-ID: <602171.patch.1a11fc172cc9@nixpkgs.nixlore.dev>
In-Reply-To: <602171@nixpkgs.nixlore.dev>
References: <602171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602171/commits/1a11fc172cc97981915d46a5dcf132001a64b1f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zamg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zamg/default.nix b/pkgs/development/python-modules/zamg/default.nix
index b5d6f87d721a..2af181822363 100644
--- a/pkgs/development/python-modules/zamg/default.nix
+++ b/pkgs/development/python-modules/zamg/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "zamg";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "killer0071234";
     repo = "python-zamg";
     tag = "v${version}";
-    hash = "sha256-sGU+fKgEVXtCAFZlTT2Vl1oLVwVJ1t+8s/U6NrnLy20=";
+    hash = "sha256-C/58AN+d79uu0tIJ15bbSKw5XpNB3fvESOJM9rtTG4c=";
   };
 
   pythonRelaxDeps = [ "async-timeout" ];
