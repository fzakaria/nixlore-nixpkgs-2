From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/osc-lib/default.nix
Date: Sun, 27 Mar 2022 22:11:08 +0000
Message-ID: <166008.patch.f4182075ff29@nixpkgs.nixlore.dev>
In-Reply-To: <166008@nixpkgs.nixlore.dev>
References: <166008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166008/commits/f4182075ff292f9c737fa2281f60ea4f514ace89
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osc-lib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/osc-lib/default.nix b/pkgs/development/python-modules/osc-lib/default.nix
index 81ae9df4cbec..e9a662412b77 100644
--- a/pkgs/development/python-modules/osc-lib/default.nix
+++ b/pkgs/development/python-modules/osc-lib/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     sha256 = "sha256-CLE9lrMMlvVrihe+N4wvIKe8t9IZ1TpHHVdn2dnvAOI=";
   };
 
-  # fake version to make pbr happy...
+  # fake version to make pbr.packaging happy and not reject it...
   PBR_VERSION = "2.5.0";
 
   nativeBuildInputs = [
