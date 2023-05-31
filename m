From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdm: 2.6.1 -> 2.7.0
Date: Wed, 31 May 2023 09:52:27 +0000
Message-ID: <235163.patch.f0f0ab209e68@nixpkgs.nixlore.dev>
In-Reply-To: <235163@nixpkgs.nixlore.dev>
References: <235163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235163/commits/f0f0ab209e68fa1e9739d7676ca0bb728f2a6a1c
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pdm-project/pdm/releases/tag/2.7.0
---
 pkgs/tools/package-management/pdm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/pdm/default.nix b/pkgs/tools/package-management/pdm/default.nix
index e3ea6d4afa52..01eda1ea0504 100644
--- a/pkgs/tools/package-management/pdm/default.nix
+++ b/pkgs/tools/package-management/pdm/default.nix
@@ -24,13 +24,13 @@ in
 with python.pkgs;
 buildPythonApplication rec {
   pname = "pdm";
-  version = "2.6.1";
+  version = "2.7.0";
   format = "pyproject";
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-EFlYhJovjZqp7yGDosUOrp60rEf8gScs1QT92ckO3qI=";
+    hash = "sha256-4dyu/neMFX/U1RuI0ZEBzdbONIHvdWyvpy1Gu5iMAcg=";
   };
 
   nativeBuildInputs = [
@@ -39,7 +39,7 @@ buildPythonApplication rec {
 
   propagatedBuildInputs = [
     blinker
-    cachecontrol
+    cacheyou
     certifi
     findpython
     installer
