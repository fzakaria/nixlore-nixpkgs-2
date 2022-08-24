From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] python310Packages.phone-modem: 0.1.1 -> 0.1.2
Date: Wed, 24 Aug 2022 20:30:35 +0000
Message-ID: <188219.patch.eedfe6b7ffa8@nixpkgs.nixlore.dev>
In-Reply-To: <188219@nixpkgs.nixlore.dev>
References: <188219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188219/commits/eedfe6b7ffa88324938d0260e1230d77c570626d
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/phone-modem/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/phone-modem/default.nix b/pkgs/development/python-modules/phone-modem/default.nix
index 969978b4884e..3d5a9d783727 100644
--- a/pkgs/development/python-modules/phone-modem/default.nix
+++ b/pkgs/development/python-modules/phone-modem/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "phone-modem";
-  version = "0.1.1";
+  version = "0.1.2";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     pname = "phone_modem";
     inherit version;
-    sha256 = "0kqa1ky5hjs9zdp3dnd8s9mz5p6z0al3hxxlgqdq9vnnpnv0lafy";
+    sha256 = "sha256-7NahK9l67MdT/dDVXsq+y0Z4cZxZ/WUW2kPpE4Wz6j0=";
   };
 
   propagatedBuildInputs = [
