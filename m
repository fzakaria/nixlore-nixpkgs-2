From: "irishgreencitrus" <irishgreencitrus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update zscroll to version 2.0.1
Date: Wed, 01 Mar 2023 21:21:52 +0000
Message-ID: <219053.patch.4b4d3a16aeec@nixpkgs.nixlore.dev>
In-Reply-To: <219053@nixpkgs.nixlore.dev>
References: <219053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219053/commits/4b4d3a16aeec11cb1dd9462dd5cdc1a5dda84bb6
X-GitHub-Login: irishgreencitrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zscroll/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/zscroll/default.nix b/pkgs/applications/misc/zscroll/default.nix
index d3424938dd9b..8d31281e3590 100644
--- a/pkgs/applications/misc/zscroll/default.nix
+++ b/pkgs/applications/misc/zscroll/default.nix
@@ -2,7 +2,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "zscroll";
-  version = "1.0";
+  version = "2.0.1";
 
   # don't prefix with python version
   namePrefix = "";
@@ -10,8 +10,8 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "noctuid";
     repo = "zscroll";
-    rev = "v${version}";
-    sha256 = "0rf9m1czy19hzpcp8dq9c5zawk0nhwfzzjxlhk9r2n06lhb81ig5";
+    rev = "${version}";
+    sha256 = "04s9qzcav2wxrrasc7irvjbzn4fvzsk1a7aw6ywd7klv61dnwjc0";
   };
 
   doCheck = false;
