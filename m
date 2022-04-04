From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.translatepy: 2.2 -> 2.3
Date: Mon, 04 Apr 2022 10:02:29 +0000
Message-ID: <167158.patch.451b243e2af9@nixpkgs.nixlore.dev>
In-Reply-To: <167158@nixpkgs.nixlore.dev>
References: <167158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167158/commits/451b243e2af9499651315c6b52d0cecd7ed0d3ef
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/translatepy/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/translatepy/default.nix b/pkgs/development/python-modules/translatepy/default.nix
index 44191bcab808..9ca12b86b309 100644
--- a/pkgs/development/python-modules/translatepy/default.nix
+++ b/pkgs/development/python-modules/translatepy/default.nix
@@ -5,18 +5,19 @@
 , beautifulsoup4
 , pyuseragents
 , inquirer
+, safeio
 , pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "translatepy";
-  version = "2.2";
+  version = "2.3";
 
   src = fetchFromGitHub {
     owner = "Animenosekai";
     repo = "translate";
     rev = "v${version}";
-    sha256 = "rnt4nmDgQXSgzwNCcsZwbQn2bv83DFhL86kebeiSosc=";
+    sha256 = "cx5OeBrB8il8KrcyOmQbQ7VCXoaA5RP++oTTxCs/PcM=";
   };
 
   propagatedBuildInputs = [
@@ -24,6 +25,7 @@ buildPythonPackage rec {
     beautifulsoup4
     pyuseragents
     inquirer
+    safeio
   ];
 
   checkInputs = [ pytestCheckHook ];
