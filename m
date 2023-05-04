From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.pyrevolve: 2.2 -> 2.2.2
Date: Thu, 04 May 2023 20:37:35 +0000
Message-ID: <229965.patch.bfe287be95f8@nixpkgs.nixlore.dev>
In-Reply-To: <229965@nixpkgs.nixlore.dev>
References: <229965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229965/commits/bfe287be95f816723baf9d5c883782fa3b38fe05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrevolve/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyrevolve/default.nix b/pkgs/development/python-modules/pyrevolve/default.nix
index 767d94ac0df9..e99c547198db 100644
--- a/pkgs/development/python-modules/pyrevolve/default.nix
+++ b/pkgs/development/python-modules/pyrevolve/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "pyrevolve";
-  version = "2.2";
+  version = "2.2.2";
 
   src = fetchFromGitHub {
     owner = "devitocodes";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-5a4zvyf2vfz8aI6vFMI2vxekYrcUi/YuPFvZnUOx+Zs=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-JLDn3WEBcdO8YYzt/MWOHB/1kcmbmZUsiH00/4Uwlxo=";
   };
 
   nativeBuildInputs = [ versioneer cython ];
