From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.qtconsole: 5.1.1 -> 5.2.0
Date: Mon, 15 Nov 2021 07:12:20 +0000
Message-ID: <146088.patch.942519b4ca1a@nixpkgs.nixlore.dev>
In-Reply-To: <146088@nixpkgs.nixlore.dev>
References: <146088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146088/commits/942519b4ca1afbf6cd27e11a09e238e8690098f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtconsole/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qtconsole/default.nix b/pkgs/development/python-modules/qtconsole/default.nix
index 9d6a483071be..f607a0021b4a 100644
--- a/pkgs/development/python-modules/qtconsole/default.nix
+++ b/pkgs/development/python-modules/qtconsole/default.nix
@@ -15,11 +15,11 @@
 
 buildPythonPackage rec {
   pname = "qtconsole";
-  version = "5.1.1";
+  version = "5.2.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "bbc34bca14f65535afcb401bc74b752bac955e5313001ba640383f7e5857dc49";
+    sha256 = "6bb4df839609f240194213407872076f871e3a3884cf8e785068e8c7f39344c6";
   };
 
   checkInputs = [ nose ] ++ lib.optionals isPy27 [mock];
