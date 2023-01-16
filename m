From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3.pkgs.particle: 0.21.0 -> 0.21.1
Date: Mon, 16 Jan 2023 11:48:49 +0000
Message-ID: <211078.patch.224c0eb6a257@nixpkgs.nixlore.dev>
In-Reply-To: <211078@nixpkgs.nixlore.dev>
References: <211078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211078/commits/224c0eb6a2573a2c476c91486caeea18a9d6cc2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/particle/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/particle/default.nix b/pkgs/development/python-modules/particle/default.nix
index a804ed19dfb5..c40dc684f8e5 100644
--- a/pkgs/development/python-modules/particle/default.nix
+++ b/pkgs/development/python-modules/particle/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , fetchPypi
 , setuptools-scm
+, hatchling
 , attrs
 , deprecated
 , hepunits
@@ -13,14 +14,16 @@
 
 buildPythonPackage rec {
   pname = "particle";
-  version = "0.21.0";
+  version = "0.21.1";
+  format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-SDdIg05+gfLNaQ+glitTf3Z/6K9HBci62mjIu9rIoX0=";
+    sha256 = "sha256-Mw9IVQoXZU8ByU6OI2Wtmo3PJuVz6KzzH7I+pPYkssQ=";
   };
   nativeBuildInputs = [
     setuptools-scm
+    hatchling
   ];
 
   propagatedBuildInputs = [
