From: "Gabriel Fontes" <hi@m7.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyssim: 0.4 -> 0.6
Date: Sat, 22 Apr 2023 20:50:10 +0000
Message-ID: <227681.patch.081a33eb3d95@nixpkgs.nixlore.dev>
In-Reply-To: <227681@nixpkgs.nixlore.dev>
References: <227681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227681/commits/081a33eb3d952aec0a913fe9dcaa1db5f2ba259d
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyssim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyssim/default.nix b/pkgs/development/python-modules/pyssim/default.nix
index cdbbfeabf887..6b32660ad02d 100644
--- a/pkgs/development/python-modules/pyssim/default.nix
+++ b/pkgs/development/python-modules/pyssim/default.nix
@@ -2,7 +2,7 @@
 
 buildPythonPackage rec {
   pname = "pyssim";
-  version = "0.4";
+  version = "0.6";
 
   propagatedBuildInputs = [ numpy scipy pillow ];
 
@@ -11,7 +11,7 @@ buildPythonPackage rec {
     owner = "jterrace";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0rnj3xdhma1fc0fg0jjsdy74ar0hgr3w8kygbnijqjdms7m3asqm";
+    sha256 = "sha256-VvxQTvDTDms6Ccyclbf9P0HEQksl5atPPzHuH8yXTmc=";
   };
 
   # Tests are copied from .travis.yml
