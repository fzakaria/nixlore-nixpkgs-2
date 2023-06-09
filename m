From: "rayanpiro" <46218596+rayanpiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.dagger-io: init at 0.6.1
Date: Fri, 09 Jun 2023 20:12:48 +0000
Message-ID: <236916.patch.e07b8bd7c428@nixpkgs.nixlore.dev>
In-Reply-To: <236916@nixpkgs.nixlore.dev>
References: <236916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236916/commits/e07b8bd7c428cfb585245cfa5a76ec4a19579775
X-GitHub-Login: rayanpiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/dagger-io/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dagger-io/default.nix b/pkgs/development/python-modules/dagger-io/default.nix
index 2dd633685aa4..a819bba9f39f 100644
--- a/pkgs/development/python-modules/dagger-io/default.nix
+++ b/pkgs/development/python-modules/dagger-io/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "dagger-io";
-  version = "v0.6.1";
+  version = "0.6.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.10";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
       owner = "dagger";
       repo = "dagger";
-      rev = version;
+      rev = "v${version}";
       sha256 = "sha256-9QQ6aDCkTWNq5KOSGF6FH6UQrOYa51ctW3CMcGrCJAQ=";
   } + "/sdk/python";
 
@@ -53,7 +53,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Dagger is a programmable CI/CD engine that runs your pipelines in containers.";
     homepage = "https://github.com/dagger/dagger";
-    changelog = "https://github.com/dagger/dagger/releases/tag/${version}";
+    changelog = "https://github.com/dagger/dagger/releases/tag/v${version}";
     license = licenses.asl20 ;
     # Just commented until I got into maintainers-list.
     # maintainers = with maintainers; [ rayanpiro ];
