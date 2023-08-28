From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.flet-core: enable tests
Date: Mon, 28 Aug 2023 02:08:23 +0000
Message-ID: <251877.patch.0ff08b4b231f@nixpkgs.nixlore.dev>
In-Reply-To: <251877@nixpkgs.nixlore.dev>
References: <251877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251877/commits/0ff08b4b231fcb88f1f7d007e37e0302a88d06fd
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/development/python-modules/flet-core/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/flet-core/default.nix b/pkgs/development/python-modules/flet-core/default.nix
index fdcd9fb924ac0..5e8a067469c8b 100644
--- a/pkgs/development/python-modules/flet-core/default.nix
+++ b/pkgs/development/python-modules/flet-core/default.nix
@@ -3,6 +3,7 @@
 
 # build-system
 , poetry-core
+, pytestCheckHook
 
 # propagates
 , typing-extensions
@@ -21,6 +22,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     poetry-core
+    pytestCheckHook
   ];
 
   propagatedBuildInputs = [
