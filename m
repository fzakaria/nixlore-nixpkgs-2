From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.jax: 0.3.0 -> 0.3.1
Date: Sat, 19 Feb 2022 04:12:57 +0000
Message-ID: <160832.patch.380ab13eacc0@nixpkgs.nixlore.dev>
In-Reply-To: <160832@nixpkgs.nixlore.dev>
References: <160832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160832/commits/380ab13eacc091185819273fadf13b27ad66d0a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jax/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
index c80629960d33..bfa5f3c9f45f 100644
--- a/pkgs/development/python-modules/jax/default.nix
+++ b/pkgs/development/python-modules/jax/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "jax";
-  version = "0.3.0";
+  version = "0.3.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -22,8 +22,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "google";
     repo = pname;
-    rev = "${pname}-v${version}";
-    sha256 = "0ndpngx5k6lf6jqjck82bbp0gs943z0wh7vs9gwbyk2bw0da7w72";
+    rev = "jax-v${version}";
+    sha256 = "sha256-lu1/Uosgm/VQTDgoEXMu0NzHl/CjZ+sYikU8SJiv+C4=";
   };
 
   patches = [
