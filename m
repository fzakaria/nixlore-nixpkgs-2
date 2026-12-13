From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mhcflurry: 2.5.38 -> 2.5.40
Date: Sun, 13 Dec 2026 07:51:58 +0000
Message-ID: <601733.patch.2c2bd320851d@nixpkgs.nixlore.dev>
In-Reply-To: <601733@nixpkgs.nixlore.dev>
References: <601733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601733/commits/2c2bd320851d96e8545efa237e80bff5edc35da3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvax/mhcflurry/compare/2.5.38...2.5.40

Changelog: https://github.com/openvax/mhcflurry/releases/tag/2.5.40
---
 pkgs/development/python-modules/mhcflurry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index 0e5c3085434e..164b3c32b488 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.5.38";
+  version = "2.5.40";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "mhcflurry";
     tag = finalAttrs.version;
-    hash = "sha256-52o49Y0jI5mgUzRG73c3LLQ0CBuaJ0GLSapK5ykZleM=";
+    hash = "sha256-MjaYIdWleu6YXf23FTPk5WHzZ0E6DxvyHck7GQ0bC1s=";
   };
 
   build-system = [
