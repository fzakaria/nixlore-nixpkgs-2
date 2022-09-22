From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.pyatome: 0.1.1 -> 0.1.2
Date: Thu, 22 Sep 2022 22:27:05 +0000
Message-ID: <192495.patch.c03b4fb965f3@nixpkgs.nixlore.dev>
In-Reply-To: <192495@nixpkgs.nixlore.dev>
References: <192495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192495/commits/c03b4fb965f3ae76886ea64a9bf7c609e5c6695c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyatome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyatome/default.nix b/pkgs/development/python-modules/pyatome/default.nix
index 7db5b4fb15eb..6d6b949a1c0e 100644
--- a/pkgs/development/python-modules/pyatome/default.nix
+++ b/pkgs/development/python-modules/pyatome/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "pyatome";
-  version = "0.1.1";
+  version = "0.1.2";
 
   src = fetchPypi {
     pname = "pyAtome";
     inherit version;
-    sha256 = "7282e7ec258c69d4ddf2a5754ff07680a1ac92f9bfb478d601fd9e944fccd834";
+    sha256 = "sha256-DGkgW6emh/esZa/alUjBbpLXlU4EVIPkysn9a0LgcJ4=";
   };
 
   propagatedBuildInputs = [ requests simplejson fake-useragent ];
