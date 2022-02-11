From: "P. R. d. O" <d.ol.rod@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.ilua: buildPythonApplication -> buildPythonPackage
Date: Fri, 11 Feb 2022 15:41:12 +0000
Message-ID: <159271.patch.82c67a927632@nixpkgs.nixlore.dev>
In-Reply-To: <159271@nixpkgs.nixlore.dev>
References: <159271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159271/commits/82c67a927632b33c260670856973ebdf62d37903
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ilua/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ilua/default.nix b/pkgs/development/python-modules/ilua/default.nix
index b5010be728c7..5b5c129c2749 100644
--- a/pkgs/development/python-modules/ilua/default.nix
+++ b/pkgs/development/python-modules/ilua/default.nix
@@ -1,5 +1,5 @@
 { lib
-, buildPythonApplication
+, buildPythonPackage
 , fetchPypi
 , jupyter_console
 , jupyter_core
@@ -8,7 +8,7 @@
 , txzmq
 }:
 
-buildPythonApplication rec {
+buildPythonPackage rec {
   pname = "ilua";
   version = "0.2.1";
   format = "pyproject";
