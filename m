From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Thu, 23 Jun 2022 16:22:26 +0000
Message-ID: <178760.patch.fa6b0f456e7e@nixpkgs.nixlore.dev>
In-Reply-To: <178760@nixpkgs.nixlore.dev>
References: <178760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178760/commits/fa6b0f456e7e683fb28149954e8d417ca5b589bf
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/clickable/default.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/clickable/default.nix b/pkgs/development/tools/clickable/default.nix
index 722755ba128a..6d3bc8663674 100644
--- a/pkgs/development/tools/clickable/default.nix
+++ b/pkgs/development/tools/clickable/default.nix
@@ -30,14 +30,15 @@ buildPythonPackage rec {
 
   checkInputs = [ pytestCheckHook ];
 
-disabledTests = [
-  # Test require network connection
-  "test_cpp_plugin"
-  "test_html"
-  "test_python"
-  "test_qml_only"
-  "test_rust"
-];
+  disabledTests = [
+    # Test require network connection
+    "test_cpp_plugin"
+    "test_html"
+    "test_python"
+    "test_qml_only"
+    "test_rust"
+  ];
+
   meta = {
     description = "A build system for Ubuntu Touch apps";
     homepage = "https://clickable-ut.dev";
