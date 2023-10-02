From: "shadeyg56" <shadeyg56@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] auto-cpufreq: remove trailing whitespace
Date: Mon, 02 Oct 2023 23:13:19 +0000
Message-ID: <258684.patch.c5751ac9bfe3@nixpkgs.nixlore.dev>
In-Reply-To: <258684@nixpkgs.nixlore.dev>
References: <258684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258684/commits/c5751ac9bfe37f4d30c74bf247f35b8e3904252d
X-GitHub-Login: shadeyg56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/auto-cpufreq/default.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
index 1f6a268c45f8..72ca49b1ca83 100644
--- a/pkgs/tools/system/auto-cpufreq/default.nix
+++ b/pkgs/tools/system/auto-cpufreq/default.nix
@@ -21,23 +21,23 @@ python3Packages.buildPythonPackage rec {
     hash = "sha256-lwimP4+qRFNQN+uHSFJHdkXYREWGwtoEc7U+bN5TDcc=";
   };
 
-  nativeBuildInputs = [ 
+  nativeBuildInputs = [
     gobject-introspection
     wrapGAppsHook
   ];
 
-  buildInputs = [ 
-    gtk3 
+  buildInputs = [
+    gtk3
     python3Packages.poetry-core
   ];
 
-  propagatedBuildInputs = with python3Packages; [ 
-    click 
-    distro 
-    psutil 
-    pygobject3 
+  propagatedBuildInputs = with python3Packages; [
+    click
+    distro
+    psutil
+    pygobject3
     poetry-dynamic-versioning
-    setuptools 
+    setuptools
   ];
 
   doCheck = false;
