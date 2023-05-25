From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.calysto-scheme: 1.4.7 -> 1.4.8
Date: Thu, 25 May 2023 07:31:32 +0000
Message-ID: <233941.patch.733b7e5bea62@nixpkgs.nixlore.dev>
In-Reply-To: <233941@nixpkgs.nixlore.dev>
References: <233941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233941/commits/733b7e5bea628e18897e15bc530b12ef04b585ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/calysto-scheme/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/calysto-scheme/default.nix b/pkgs/development/python-modules/calysto-scheme/default.nix
index 8a4d100cd414..1e0dc0cd102d 100644
--- a/pkgs/development/python-modules/calysto-scheme/default.nix
+++ b/pkgs/development/python-modules/calysto-scheme/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "calysto-scheme";
-  version = "1.4.7";
+  version = "1.4.8";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "Calysto";
     repo = "calysto_scheme";
-    rev = "v${version}";
-    hash = "sha256-5InImTbucggjf/tl8K31ZtLrwu5hqvggl7sYb0eqIEg=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-gTBXdjm6Ry6DpjO9tP+acYxM+DQDh4dZQF+pyXrUCiI=";
   };
 
   propagatedBuildInputs = [
