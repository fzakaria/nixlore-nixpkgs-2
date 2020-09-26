From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyznap: 1.5.0 -> 1.6.0
Date: Sat, 26 Sep 2020 10:04:53 +0000
Message-ID: <98843.patch.d868a5c69c27@nixpkgs.nixlore.dev>
In-Reply-To: <98843@nixpkgs.nixlore.dev>
References: <98843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98843/commits/d868a5c69c27b58a7bb5ae7a283be9c517960f37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/pyznap/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/backup/pyznap/default.nix b/pkgs/tools/backup/pyznap/default.nix
index b04aab345320..81f3a99ecd91 100644
--- a/pkgs/tools/backup/pyznap/default.nix
+++ b/pkgs/tools/backup/pyznap/default.nix
@@ -6,16 +6,16 @@
 
 buildPythonApplication rec {
   pname = "pyznap";
-  version = "1.5.0";
+  version = "1.6.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0s8glb6kbwwha6zgzfrf195r1qkrv1a9wagyhhm3kryv7c88mqnp";
+    sha256 = "88bf1d6de2c11f14acbdfa01b61eb95c94f95d829ddebdaee3786b64ccb93ae3";
   };
 
   propagatedBuildInputs = [
     setuptools
-  ];  
+  ];
 
   # tests aren't included in the PyPI packages
   doCheck = false;
