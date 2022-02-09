From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.ufoLib2: 0.13.0 -> 0.13.1
Date: Wed, 09 Feb 2022 09:38:09 +0000
Message-ID: <158766.patch.1b45105a8aee@nixpkgs.nixlore.dev>
In-Reply-To: <158766@nixpkgs.nixlore.dev>
References: <158766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158766/commits/1b45105a8aee24c8201adeca88d38ccfd260d529
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ufoLib2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ufoLib2/default.nix b/pkgs/development/python-modules/ufoLib2/default.nix
index 6697e0b705f1..21894203d1ad 100644
--- a/pkgs/development/python-modules/ufoLib2/default.nix
+++ b/pkgs/development/python-modules/ufoLib2/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "ufoLib2";
-  version = "0.13.0";
+  version = "0.13.1";
 
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "xJfvyNE+30BgNirX8u1xhKcD8pM3owRAVC4WX+qFqEM=";
+    sha256 = "sha256-MnWi2mI+bUt+4pyYTNs6W4a7wj8KHOlEhti7XDCKpHs=";
   };
 
   propagatedBuildInputs = [
