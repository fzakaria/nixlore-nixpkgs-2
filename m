From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_078/100]_python3.pkgs.pygobject3:_3.43.1_=E2=86=92_3.44.?= =?utf-8?q?0?=
Date: Mon, 12 Dec 2022 08:55:29 +0000
Message-ID: <205737.patch.781dce32a944@nixpkgs.nixlore.dev>
In-Reply-To: <205737@nixpkgs.nixlore.dev>
References: <205737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205737/commits/781dce32a9448ca45b63c183204259c87581c630
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/pygobject/-/compare/3.43.1...3.44.0

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/development/python-modules/pygobject/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
index 2d74b75dd183..2652db12e7f1 100644
--- a/pkgs/development/python-modules/pygobject/3.nix
+++ b/pkgs/development/python-modules/pygobject/3.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "pygobject";
-  version = "3.43.1";
+  version = "3.44.0";
 
   outputs = [ "out" "dev" ];
 
@@ -27,7 +27,7 @@ buildPythonPackage rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "55ImenkMC5kJkru8QUmIy5apXAotSBQ2Xn9WzfqN9hM=";
+    sha256 = "9oY9ajtw2azkw2qZAdOeQsiAHREwnKKos0WdHCTjS38=";
   };
 
   depsBuildBuild = [
