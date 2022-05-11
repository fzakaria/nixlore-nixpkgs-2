From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.azure-eventhub: 5.7.0 -> 5.9.0
Date: Wed, 11 May 2022 06:43:58 +0000
Message-ID: <172453.patch.4c07ec0b3a8c@nixpkgs.nixlore.dev>
In-Reply-To: <172453@nixpkgs.nixlore.dev>
References: <172453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172453/commits/4c07ec0b3a8cce4595bb82b3c76ce189128501d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/azure-eventhub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-eventhub/default.nix b/pkgs/development/python-modules/azure-eventhub/default.nix
index de3ddb803aa5..d7d4e0f641f0 100644
--- a/pkgs/development/python-modules/azure-eventhub/default.nix
+++ b/pkgs/development/python-modules/azure-eventhub/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "azure-eventhub";
-  version = "5.7.0";
+  version = "5.9.0";
 
   src = fetchPypi {
     inherit pname version;
     extension = "zip";
-    sha256 = "6ac364e5f1c5b376604c3b5a25ad0be5e3a5f96368f590e05b47e6745f1006ee";
+    sha256 = "sha256-UJxrNR2wwWdKfDMwjm/+vFqb0rCp0QvLL6PQo6R9QtA=";
   };
 
   propagatedBuildInputs = [
