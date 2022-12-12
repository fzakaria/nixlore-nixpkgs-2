From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] khard: 0.17.0->0.18.0
Date: Mon, 12 Dec 2022 19:01:30 +0000
Message-ID: <205818.patch.18289a67b03f@nixpkgs.nixlore.dev>
In-Reply-To: <205818@nixpkgs.nixlore.dev>
References: <205818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205818/commits/18289a67b03f02876065a06f34c3acd52be25127
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/khard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/khard/default.nix b/pkgs/applications/misc/khard/default.nix
index f098cd6dbfb6..6ed433198f5b 100644
--- a/pkgs/applications/misc/khard/default.nix
+++ b/pkgs/applications/misc/khard/default.nix
@@ -1,12 +1,12 @@
 { lib, python3 }:
 
 python3.pkgs.buildPythonApplication rec {
-  version = "0.17.0";
+  version = "0.18.0";
   pname = "khard";
 
   src = python3.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "062nv4xkfsjc11k9m52dh6xjn9z68a4a6x1s8z05wwv4jbp1lkhn";
+    sha256 = "05860fdayqap128l7i6bcmi9kdyi2gx02g2pmh88d56xgysd927y";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
