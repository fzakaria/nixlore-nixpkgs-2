From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.survey: 3.4.3 -> 4.4.0
Date: Sun, 18 Jun 2023 14:26:29 +0000
Message-ID: <238427.patch.faa692c7b0ae@nixpkgs.nixlore.dev>
In-Reply-To: <238427@nixpkgs.nixlore.dev>
References: <238427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238427/commits/faa692c7b0aeac3c9117e42b281c5727436d050c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/survey/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/survey/default.nix b/pkgs/development/python-modules/survey/default.nix
index f03ad5070102..125875c195cf 100644
--- a/pkgs/development/python-modules/survey/default.nix
+++ b/pkgs/development/python-modules/survey/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "survey";
-  version = "3.4.3";
+  version = "4.4.0";
 
   disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-TK89quY3bpNIEz1n3Ecew4FnTH6QgeSLdDNV86gq7+I=";
+    hash = "sha256-5pesfVIUA0+po8a9MggowZu+UVtZv9hbZHwxMSuZhRg=";
   };
 
   propagatedBuildInputs = [
