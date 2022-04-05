From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hachoir: 3.1.2 -> 3.1.3
Date: Tue, 05 Apr 2022 03:35:55 +0000
Message-ID: <167272.patch.40029c26ccba@nixpkgs.nixlore.dev>
In-Reply-To: <167272@nixpkgs.nixlore.dev>
References: <167272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167272/commits/40029c26ccbaa1f8ac9efce80371642d818a7f62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hachoir/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hachoir/default.nix b/pkgs/development/python-modules/hachoir/default.nix
index 2c46b14a2744..8ba9438ecec8 100644
--- a/pkgs/development/python-modules/hachoir/default.nix
+++ b/pkgs/development/python-modules/hachoir/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "hachoir";
-  version = "3.1.2";
+  version = "3.1.3";
 
   src = fetchFromGitHub {
     owner = "vstinner";
     repo = pname;
     rev = version;
-    sha256 = "06544qmmimvaznwcjs8wwfih1frdd7anwcw5z07cf69l8p146p0y";
+    sha256 = "sha256-iTYW1jrbrpwPABpID6E/D558056kHCu8jdb8XqKvHK4=";
   };
 
   propagatedBuildInputs = [
