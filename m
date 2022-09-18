From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.tempest: 31.1.0 -> 32.0.0
Date: Sun, 18 Sep 2022 05:22:42 +0000
Message-ID: <191740.patch.bb6b23c6f285@nixpkgs.nixlore.dev>
In-Reply-To: <191740@nixpkgs.nixlore.dev>
References: <191740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191740/commits/bb6b23c6f285b5721be6e27ddef59ebe8103685f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tempest/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
index 9eae17b3e178..7f50fc8f3023 100644
--- a/pkgs/development/python-modules/tempest/default.nix
+++ b/pkgs/development/python-modules/tempest/default.nix
@@ -28,11 +28,11 @@
 
 buildPythonApplication rec {
   pname = "tempest";
-  version = "31.1.0";
+  version = "32.0.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-EaDFnIxaAGBDViAVzMjZev3jXmb3NIlMlcg4BiwoAq4=";
+    sha256 = "sha256-MPaGhT2H8Hzk29qylQru9Z6QaRrHM+9I7N5qhe9Wts4=";
   };
 
   propagatedBuildInputs = [
