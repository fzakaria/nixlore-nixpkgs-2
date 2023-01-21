From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.cupy: fix lint issue
Date: Sat, 21 Jan 2023 03:53:22 +0000
Message-ID: <211870.patch.775589f43ded@nixpkgs.nixlore.dev>
In-Reply-To: <211870@nixpkgs.nixlore.dev>
References: <211870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211870/commits/775589f43dedf01e7a32ff960bd1d0e990b55c81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cupy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index b739ae865473..eca5cb6e87ab 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -18,7 +18,7 @@ let
 in buildPythonPackage rec {
   pname = "cupy";
   version = "11.5.0";
- 
+
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
