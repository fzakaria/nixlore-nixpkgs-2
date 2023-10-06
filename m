From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python311Packages.rjsmin: add pythonImportsCheck
Date: Fri, 06 Oct 2023 19:54:39 +0000
Message-ID: <259442.patch.326967995062@nixpkgs.nixlore.dev>
In-Reply-To: <259442@nixpkgs.nixlore.dev>
References: <259442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259442/commits/3269679950620d5ab9e548728ced5586ec3eede8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rjsmin/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/rjsmin/default.nix b/pkgs/development/python-modules/rjsmin/default.nix
index 1499299e98b5..f2a7a7874e6f 100644
--- a/pkgs/development/python-modules/rjsmin/default.nix
+++ b/pkgs/development/python-modules/rjsmin/default.nix
@@ -20,6 +20,10 @@ buildPythonPackage rec {
   # tests auto-discovery
   doCheck = false;
 
+  pythonImportsCheck = [
+    "rjsmin"
+  ];
+
   meta = with lib; {
     description = "Module to minify Javascript";
     homepage = "http://opensource.perlig.de/rjsmin/";
