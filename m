From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cm-rgb: add pysensors and lm_sensors
Date: Fri, 19 Feb 2021 15:55:30 +0000
Message-ID: <113700.patch.a48cf376e1b0@nixpkgs.nixlore.dev>
In-Reply-To: <113700@nixpkgs.nixlore.dev>
References: <113700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113700/commits/a48cf376e1b0464e1ad9aeeb77833daa8e4e69b6
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/cm-rgb/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/system/cm-rgb/default.nix b/pkgs/tools/system/cm-rgb/default.nix
index 47fdba50c5e8..72236ee46997 100644
--- a/pkgs/tools/system/cm-rgb/default.nix
+++ b/pkgs/tools/system/cm-rgb/default.nix
@@ -6,8 +6,10 @@
 , wrapGAppsHook
 , click
 , hidapi
+, lm_sensors
 , psutil
 , pygobject3
+, pysensors
 }:
 
 buildPythonApplication rec {
@@ -32,8 +34,10 @@ buildPythonApplication rec {
   propagatedBuildInputs = [
     click
     hidapi
+    lm_sensors
     psutil
     pygobject3
+    pysensors
   ];
 
   postInstall = ''
