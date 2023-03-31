From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.miniaudio: 1.55 -> 1.56
Date: Fri, 31 Mar 2023 21:31:19 +0000
Message-ID: <224134.patch.ed4aff0eaf94@nixpkgs.nixlore.dev>
In-Reply-To: <224134@nixpkgs.nixlore.dev>
References: <224134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224134/commits/ed4aff0eaf94af48723e914515f731c4aa512ac1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/irmen/pyminiaudio/compare/refs/tags/v1.55...v1.56

Changelog: https://github.com/irmen/pyminiaudio/releases/tag/v1.56
---
 pkgs/development/python-modules/miniaudio/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/miniaudio/default.nix b/pkgs/development/python-modules/miniaudio/default.nix
index 7c681d849b3a..bd640980f07d 100644
--- a/pkgs/development/python-modules/miniaudio/default.nix
+++ b/pkgs/development/python-modules/miniaudio/default.nix
@@ -11,15 +11,17 @@
 
 buildPythonPackage rec {
   pname = "miniaudio";
-  version = "1.55";
+  version = "1.56";
 
   disabled = pythonOlder "3.6";
 
+  format = "setuptools";
+
   src = fetchFromGitHub {
     owner = "irmen";
     repo = "pyminiaudio";
     rev = "refs/tags/v${version}";
-    hash = "sha256-na8pnYIoawICbsVquzlmfYZtIagsVBudFOKJ62jSTGM=";
+    hash = "sha256-vNh9BupU6T+Gfa8fdt8r3/vqtTtfVDyrxM9GkFUcDcI=";
   };
 
   buildInputs = lib.optionals stdenv.isDarwin [
