From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.hole: 0.7.0 -> 0.8.0
Date: Fri, 23 Dec 2022 21:20:04 +0000
Message-ID: <207469.patch.5b211efbe85e@nixpkgs.nixlore.dev>
In-Reply-To: <207469@nixpkgs.nixlore.dev>
References: <207469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207469/commits/5b211efbe85ed58d9459b15aeda026255706f87f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/home-assistant-ecosystem/python-hole/releases/tag/0.8.0
---
 pkgs/development/python-modules/hole/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hole/default.nix b/pkgs/development/python-modules/hole/default.nix
index e80327bac46b..37ac10cdfcaf 100644
--- a/pkgs/development/python-modules/hole/default.nix
+++ b/pkgs/development/python-modules/hole/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "hole";
-  version = "0.7.0";
+  version = "0.8.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-yZpzGfB5RTWaRn2DmT+cbSDC0pL16FyUc0Nr/V6TlhU=";
+    hash = "sha256-zkghLJe1SzN2qOeL23+T2ISjGkuODd9tJA1tO3hw2a0=";
   };
 
   propagatedBuildInputs = [
