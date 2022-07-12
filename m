From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.pyruckus: 0.14 -> 0.16
Date: Tue, 12 Jul 2022 22:17:56 +0000
Message-ID: <181287.patch.567fd7b18497@nixpkgs.nixlore.dev>
In-Reply-To: <181287@nixpkgs.nixlore.dev>
References: <181287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181287/commits/567fd7b18497a04fe5e86627f55ecb9559b8fb51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyruckus/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyruckus/default.nix b/pkgs/development/python-modules/pyruckus/default.nix
index 5129631426b5..336be72a9239 100644
--- a/pkgs/development/python-modules/pyruckus/default.nix
+++ b/pkgs/development/python-modules/pyruckus/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pyruckus";
-  version = "0.14";
+  version = "0.16";
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "gabe565";
     repo = pname;
-    rev = version;
-    sha256 = "069asvx7g2gywpmid0cbf84mlzhgha4yqd47y09syz09zgv34a36";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-SVE5BrCCQgCrhOC0CSGgbZ9TEY3iZ9Rp/xMUShPAxxM=";
   };
 
   propagatedBuildInputs = [
