From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/69] python310Packages.nestedtext: remove flitBuildHook
Date: Mon, 28 Aug 2023 02:21:09 +0000
Message-ID: <251880.patch.f958785a4725@nixpkgs.nixlore.dev>
In-Reply-To: <251880@nixpkgs.nixlore.dev>
References: <251880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251880/commits/f958785a4725c120c6940e529bea9111ab20ad4f
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nestedtext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nestedtext/default.nix b/pkgs/development/python-modules/nestedtext/default.nix
index 807060528eeea..185fffba413a8 100644
--- a/pkgs/development/python-modules/nestedtext/default.nix
+++ b/pkgs/development/python-modules/nestedtext/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , docopt
 , fetchFromGitHub
-, flitBuildHook
+, flit-core
 , hypothesis
 , inform
 , nestedtext
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    flitBuildHook
+    flit-core
   ];
 
   propagatedBuildInputs = [
