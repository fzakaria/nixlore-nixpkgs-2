From: "Joris" <joris@guyonvarch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edir: 2.7.3 -> 2.16
Date: Fri, 27 Jan 2023 08:44:37 +0000
Message-ID: <212922.patch.ad56098436ac@nixpkgs.nixlore.dev>
In-Reply-To: <212922@nixpkgs.nixlore.dev>
References: <212922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212922/commits/ad56098436acac8d42472385d4ad8c65f7a32b5c
X-GitHub-Login: guyonvarch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/edir/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/edir/default.nix b/pkgs/tools/misc/edir/default.nix
index 7cd621be76a8..8bfeae8586ae 100644
--- a/pkgs/tools/misc/edir/default.nix
+++ b/pkgs/tools/misc/edir/default.nix
@@ -2,11 +2,11 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "edir";
-  version = "2.7.3";
+  version = "2.16";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "06nsy9ikljc437368l38hsw75whacn3j6jwmdgg766q61pnifhkp";
+    sha256 = "ro1GZkJ6xDZcMRaWTAW/a2qhFbZAxsduvGO3C4sOI+A=";
   };
 
   meta = with lib; {
