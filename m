From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python310Packages.pulumi: remove packages from tests which shouldn't be used
Date: Tue, 28 Jun 2022 15:52:16 +0000
Message-ID: <179455.patch.8c373a38ce43@nixpkgs.nixlore.dev>
In-Reply-To: <179455@nixpkgs.nixlore.dev>
References: <179455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179455/commits/8c373a38ce43793604900c05cc53c382e8114ba8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pulumi/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/python-modules/pulumi/default.nix b/pkgs/development/python-modules/pulumi/default.nix
index 3fb33af88958..52a3cbcf91af 100644
--- a/pkgs/development/python-modules/pulumi/default.nix
+++ b/pkgs/development/python-modules/pulumi/default.nix
@@ -13,15 +13,11 @@
 
 
 # for tests
-, tox
 , go
 , pulumictl
-, bash
 , pylint
 , pytest
 , pytest-timeout
-, coverage
-, black
 , wheel
 , pytest-asyncio
 
@@ -55,15 +51,11 @@ buildPythonPackage rec {
     pulumi-bin
     pulumictl
     mypy
-    bash
     go
-    tox
     pytest
     pytest-timeout
-    coverage
     pytest-asyncio
     wheel
-    black
   ];
 
   sourceRoot="source/sdk/python/lib";
