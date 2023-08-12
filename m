From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.mdformat-beautysh: add missing input
Date: Sat, 12 Aug 2023 07:53:17 +0000
Message-ID: <248677.patch.852c6ab21d30@nixpkgs.nixlore.dev>
In-Reply-To: <248677@nixpkgs.nixlore.dev>
References: <248677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248677/commits/852c6ab21d301c37c4c738d088e5bc7a7ca78321
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mdformat-beautysh/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mdformat-beautysh/default.nix b/pkgs/development/python-modules/mdformat-beautysh/default.nix
index 522494f783fe..779f89f7769c 100644
--- a/pkgs/development/python-modules/mdformat-beautysh/default.nix
+++ b/pkgs/development/python-modules/mdformat-beautysh/default.nix
@@ -7,6 +7,7 @@
 , mdit-py-plugins
 , poetry-core
 , pythonOlder
+, wheel
 }:
 
 buildPythonPackage rec {
@@ -25,6 +26,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     poetry-core
+    wheel
   ];
 
   buildInputs = [
