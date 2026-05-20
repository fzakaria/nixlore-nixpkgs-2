From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cli-helpers: 2.15.1 -> 2.15.7
Date: Wed, 20 May 2026 06:52:48 +0000
Message-ID: <522156.patch.49278185fb22@nixpkgs.nixlore.dev>
In-Reply-To: <522156@nixpkgs.nixlore.dev>
References: <522156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522156/commits/49278185fb221d4c49e328eec63d6625838b3dc4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cli-helpers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cli-helpers/default.nix b/pkgs/development/python-modules/cli-helpers/default.nix
index b8106f39a662..329102e4a8b5 100644
--- a/pkgs/development/python-modules/cli-helpers/default.nix
+++ b/pkgs/development/python-modules/cli-helpers/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "cli-helpers";
-  version = "2.15.1";
+  version = "2.15.7";
   pyproject = true;
 
   src = fetchPypi {
     pname = "cli_helpers";
     inherit version;
-    hash = "sha256-6cCCbdooVXRetjs/2OM7asiIEYjyupHlGlFu2DP8DLg=";
+    hash = "sha256-vYbvZSs3DFuZT1wDf3u2nZbxEVzbTpUekpDWe4sgP/c=";
   };
 
   build-system = [ setuptools ];
