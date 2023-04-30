From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-synapse.tools.synadm: 0.40 -> 0.41.2
Date: Sun, 30 Apr 2023 20:58:50 +0000
Message-ID: <229179.patch.2ad790a0c14d@nixpkgs.nixlore.dev>
In-Reply-To: <229179@nixpkgs.nixlore.dev>
References: <229179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229179/commits/2ad790a0c14d350a8d189d6b314b912689f93acc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/JOJ0/synadm/releases/tag/v0.41
https://github.com/JOJ0/synadm/releases/tag/v0.41.1
https://github.com/JOJ0/synadm/releases/tag/v0.41.2
---
 pkgs/servers/matrix-synapse/tools/synadm.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/matrix-synapse/tools/synadm.nix b/pkgs/servers/matrix-synapse/tools/synadm.nix
index 73199c27383c..77117a674ce2 100644
--- a/pkgs/servers/matrix-synapse/tools/synadm.nix
+++ b/pkgs/servers/matrix-synapse/tools/synadm.nix
@@ -4,12 +4,12 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "synadm";
-  version = "0.40";
+  version = "0.41.2";
   format = "setuptools";
 
   src = python3.pkgs.fetchPypi {
     inherit pname version;
-    hash = "sha256-iDG2wsC0820unKlKNDKwgCNC+SAWJm8ltSB4knmLqeQ=";
+    hash = "sha256-wSpgc1umBMLCc2ThfYSuNNnzqWXyEQM0XhTuOAQaiXg=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
@@ -35,6 +35,7 @@ python3.pkgs.buildPythonApplication rec {
       conveniently issue commands available via its admin API's
       (matrix-org/synapse@master/docs/admin_api)
     '';
+    changelog = "https://github.com/JOJ0/synadm/releases/tag/v${version}";
     homepage = "https://github.com/JOJ0/synadm";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ hexa ];
