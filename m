From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.tinydb: 4.7.0 -> 4.7.1
Date: Sun, 22 Jan 2023 19:51:06 +0000
Message-ID: <212159.patch.b29703a4b12c@nixpkgs.nixlore.dev>
In-Reply-To: <212159@nixpkgs.nixlore.dev>
References: <212159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212159/commits/b29703a4b12ca93395f6a4c95770ad92bac06960
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinydb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tinydb/default.nix b/pkgs/development/python-modules/tinydb/default.nix
index 3601c6902da0..87d3502f6e03 100644
--- a/pkgs/development/python-modules/tinydb/default.nix
+++ b/pkgs/development/python-modules/tinydb/default.nix
@@ -10,15 +10,15 @@
 
 buildPythonPackage rec {
   pname = "tinydb";
-  version = "4.7.0";
+  version = "4.7.1";
   disabled = pythonOlder "3.5";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "msiemens";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-cAIo/qdIOIpPt9vPan5oJfKtH2Gmrm03aLuAHpfUfLY=";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-nKsTMakCOBVHDDp8AX/xDkvHpCMBoIb0pa24F4VX/14=";
   };
 
   nativeBuildInputs = [
