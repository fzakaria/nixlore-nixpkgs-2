From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.lektor: 3.3.2 -> 3.3.3
Date: Tue, 05 Apr 2022 20:13:21 +0000
Message-ID: <167398.patch.bcf7e9346dd0@nixpkgs.nixlore.dev>
In-Reply-To: <167398@nixpkgs.nixlore.dev>
References: <167398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167398/commits/bcf7e9346dd060cb1ef800435b22c4865039ff0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lektor/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lektor/default.nix b/pkgs/development/python-modules/lektor/default.nix
index 918cbd2591c2..a0584dd06cbe 100644
--- a/pkgs/development/python-modules/lektor/default.nix
+++ b/pkgs/development/python-modules/lektor/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "lektor";
-  version = "3.3.2";
+  version = "3.3.3";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "lektor";
     repo = "lektor";
-    rev = "v${version}";
-    sha256 = "sha256-PNHQ87aO+b1xseupIOsO7MXdr16s0gjoHGnZhPlKKRY=";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-3jPN4VQdIUVjSSGJxPek2RrnXzCwkDxoEBqk4vuL+nc=";
   };
 
   propagatedBuildInputs = [
