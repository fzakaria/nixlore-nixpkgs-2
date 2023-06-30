From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.heatshrink2: 0.11.0 -> 0.12.0
Date: Fri, 30 Jun 2023 18:44:54 +0000
Message-ID: <240777.patch.ebfcf3d9bdda@nixpkgs.nixlore.dev>
In-Reply-To: <240777@nixpkgs.nixlore.dev>
References: <240777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240777/commits/ebfcf3d9bdda5e98f32e4cad47c6c3e21b9417b5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/eerimoq/pyheatshrink/compare/0.11.0...0.12.0
---
 pkgs/development/python-modules/heatshrink2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/heatshrink2/default.nix b/pkgs/development/python-modules/heatshrink2/default.nix
index 4edc94167c9e..db469ff784f5 100644
--- a/pkgs/development/python-modules/heatshrink2/default.nix
+++ b/pkgs/development/python-modules/heatshrink2/default.nix
@@ -5,14 +5,14 @@
 
 buildPythonPackage rec {
   pname = "heatshrink2";
-  version = "0.11.0";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "eerimoq";
     repo = "pyheatshrink";
     rev = version;
     fetchSubmodules = true;
-    hash = "sha256-P3IofGbW4x+erGCyxIPvD9aNHIJ/GjjWgno4n95SQoQ=";
+    hash = "sha256-JthHYq78SYr49+sTNtLZ8GjtrHcr1dzXcPskTrb4M3o=";
   };
 
   pythonImportsCheck = [ "heatshrink2" ];
