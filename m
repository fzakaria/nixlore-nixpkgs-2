From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.datafusion: 22.0.0 -> 23.0.0
Date: Mon, 01 May 2023 19:59:11 +0000
Message-ID: <229354.patch.75fea21c44ed@nixpkgs.nixlore.dev>
In-Reply-To: <229354@nixpkgs.nixlore.dev>
References: <229354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229354/commits/75fea21c44ed23ad363abc92004ef3ada16332f9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/apache/arrow-datafusion-python/compare/22.0.0...23.0.0
---
 pkgs/development/python-modules/datafusion/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/datafusion/default.nix b/pkgs/development/python-modules/datafusion/default.nix
index b4d5292a8d8a..fab3ea7a554b 100644
--- a/pkgs/development/python-modules/datafusion/default.nix
+++ b/pkgs/development/python-modules/datafusion/default.nix
@@ -32,21 +32,21 @@ in
 
 buildPythonPackage rec {
   pname = "datafusion";
-  version = "22.0.0";
+  version = "23.0.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     name = "datafusion-source";
     owner = "apache";
     repo = "arrow-datafusion-python";
-    rev = "22.0.0";
-    hash = "sha256-EKurQ4h5IOTU3JiGN+MHrDciQUadUrywNRhnv9S/9iY=";
+    rev = "23.0.0";
+    hash = "sha256-ndee7aNmoTtZyfl9UUXdNVHkp0GAuJWkyfZJyRrGwn8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     name = "datafusion-cargo-deps";
     inherit src pname version;
-    hash = "sha256-0kfavTFqsQ1Uvg5nQw6VFGlvih8ysOyS2KGT4cTIsVI=";
+    hash = "sha256-eDweEc+7dDbF0WBi6M5XAPIiHRjlYAdf2eNJdwj4D7c=";
   };
 
   nativeBuildInputs = with rustPlatform; [
