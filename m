From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdm: 2.4.6 -> 2.4.9
Date: Sun, 02 Apr 2023 06:23:46 +0000
Message-ID: <224324.patch.bf9264f6c74e@nixpkgs.nixlore.dev>
In-Reply-To: <224324@nixpkgs.nixlore.dev>
References: <224324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224324/commits/bf9264f6c74e9be611032abcd94112272d8e4c50
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pdm-project/pdm/releases/tag/2.4.7
https://github.com/pdm-project/pdm/releases/tag/2.4.8
https://github.com/pdm-project/pdm/releases/tag/2.4.9
---
 pkgs/tools/package-management/pdm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/pdm/default.nix b/pkgs/tools/package-management/pdm/default.nix
index 08bb7fe2d2f3..26b146e853bc 100644
--- a/pkgs/tools/package-management/pdm/default.nix
+++ b/pkgs/tools/package-management/pdm/default.nix
@@ -33,13 +33,13 @@ in
 with python.pkgs;
 buildPythonApplication rec {
   pname = "pdm";
-  version = "2.4.6";
+  version = "2.4.9";
   format = "pyproject";
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-g+fQxq2kwhNXXEJG2n5n4f9GMkmmLsjpHoay152fcVQ=";
+    hash = "sha256-28b/sZXzmrJLS8tQf+mXiaYaMhWdi/In8xF7lPMn8vI=";
   };
 
   nativeBuildInputs = [
