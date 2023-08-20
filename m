From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.pystache: add pythonImportsCheck
Date: Sun, 20 Aug 2023 00:39:30 +0000
Message-ID: <250275.patch.57c568747399@nixpkgs.nixlore.dev>
In-Reply-To: <250275@nixpkgs.nixlore.dev>
References: <250275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250275/commits/57c56874739923c8f915b1ceda44251730166743
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pystache/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pystache/default.nix b/pkgs/development/python-modules/pystache/default.nix
index 3586be89a08c..19d9b2cdf490 100644
--- a/pkgs/development/python-modules/pystache/default.nix
+++ b/pkgs/development/python-modules/pystache/default.nix
@@ -28,6 +28,10 @@ buildPythonPackage rec {
     unittestCheckHook
   ];
 
+  pythonImportsCheck = [
+    "pystache"
+  ];
+
   meta = with lib; {
     description = "A framework-agnostic, logic-free templating system inspired by ctemplate and et";
     homepage = "https://github.com/defunkt/pystache";
