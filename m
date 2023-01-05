From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.meross-iot: 0.4.5.6 -> 0.4.5.7
Date: Thu, 05 Jan 2023 20:19:47 +0000
Message-ID: <209205.patch.7f168e0c85c2@nixpkgs.nixlore.dev>
In-Reply-To: <209205@nixpkgs.nixlore.dev>
References: <209205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209205/commits/7f168e0c85c2d36987b2a6061625a4784ac6d31e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/albertogeniola/MerossIot/releases/tag/0.4.5.7
---
 pkgs/development/python-modules/meross-iot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/meross-iot/default.nix b/pkgs/development/python-modules/meross-iot/default.nix
index 9e91bafad017..42394201fe31 100644
--- a/pkgs/development/python-modules/meross-iot/default.nix
+++ b/pkgs/development/python-modules/meross-iot/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "meross-iot";
-  version = "0.4.5.6";
+  version = "0.4.5.7";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "albertogeniola";
     repo = "MerossIot";
     rev = "refs/tags/${version}";
-    hash = "sha256-rCV2C+kseCU0AGqpjbF3bs+H2T8Xr6F3v1edQdHqZSY=";
+    hash = "sha256-nheTAMXX0IZE1XH2+o9ML1Qt9zMw7oTZi4Cba+LdG4s=";
   };
 
   propagatedBuildInputs = [
