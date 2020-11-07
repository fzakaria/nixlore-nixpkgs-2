From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] python37Packages.canonicaljson: 1.3.0 -> 1.4.0
Date: Sat, 07 Nov 2020 17:07:48 +0000
Message-ID: <103093.patch.3a10a004bb58@nixpkgs.nixlore.dev>
In-Reply-To: <103093@nixpkgs.nixlore.dev>
References: <103093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103093/commits/3a10a004bb5802d5f23c58886722e4239705e733
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ed9c3d4796394dbf2d4e0c444d2717a5f636626f)
---
 pkgs/development/python-modules/canonicaljson/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/canonicaljson/default.nix b/pkgs/development/python-modules/canonicaljson/default.nix
index 229133dd1bb7..1dbc8c6851d7 100644
--- a/pkgs/development/python-modules/canonicaljson/default.nix
+++ b/pkgs/development/python-modules/canonicaljson/default.nix
@@ -4,12 +4,12 @@
 
 buildPythonPackage rec {
   pname = "canonicaljson";
-  version = "1.3.0";
+  version = "1.4.0";
   disabled = isPy27;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0v2b72n28fi763xxv9vrf4qc61anl2ys9njy7hlm719fdaq3sxml";
+    sha256 = "0c86g0vvzdcg3nrcsqnbzlfhpprc2i894p8i14hska56yl27d6w9";
   };
 
   propagatedBuildInputs = [
