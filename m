From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdm: 2.5.2 -> 2.6.1
Date: Thu, 11 May 2023 14:15:25 +0000
Message-ID: <231302.patch.6953c7664e08@nixpkgs.nixlore.dev>
In-Reply-To: <231302@nixpkgs.nixlore.dev>
References: <231302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231302/commits/6953c7664e08bdced7f948fe437a62c93a696575
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/pdm-project/pdm/compare/2.5.2...2.6.1
changelogs:
  https://github.com/pdm-project/pdm/releases/tag/2.5.3
  https://github.com/pdm-project/pdm/releases/tag/2.5.4
  https://github.com/pdm-project/pdm/releases/tag/2.5.5
  https://github.com/pdm-project/pdm/releases/tag/2.5.6
  https://github.com/pdm-project/pdm/releases/tag/2.6.0
  https://github.com/pdm-project/pdm/releases/tag/2.6.1
---
 pkgs/tools/package-management/pdm/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/pdm/default.nix b/pkgs/tools/package-management/pdm/default.nix
index 86abe5a0a93f..7582a6efe624 100644
--- a/pkgs/tools/package-management/pdm/default.nix
+++ b/pkgs/tools/package-management/pdm/default.nix
@@ -24,13 +24,13 @@ in
 with python.pkgs;
 buildPythonApplication rec {
   pname = "pdm";
-  version = "2.5.2";
+  version = "2.6.1";
   format = "pyproject";
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-MIy7dmfPju+x9gB3Hgke4BAC9UVagwTsBLql21HMvMc=";
+    hash = "sha256-EFlYhJovjZqp7yGDosUOrp60rEf8gScs1QT92ckO3qI=";
   };
 
   nativeBuildInputs = [
@@ -68,6 +68,7 @@ buildPythonApplication rec {
     pytest-mock
     pytest-rerunfailures
     pytest-xdist
+    pytest-httpserver
   ];
 
   pytestFlagsArray = [
