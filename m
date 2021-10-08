From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aionanoleaf: 0.0.2 -> 0.0.3
Date: Fri, 08 Oct 2021 10:04:50 +0000
Message-ID: <140963.patch.0439b500a3e0@nixpkgs.nixlore.dev>
In-Reply-To: <140963@nixpkgs.nixlore.dev>
References: <140963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140963/commits/0439b500a3e01e9fc1bc15ac173533955c0f3dfc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aionanoleaf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aionanoleaf/default.nix b/pkgs/development/python-modules/aionanoleaf/default.nix
index 96c0270566c1..65b5e37f431b 100644
--- a/pkgs/development/python-modules/aionanoleaf/default.nix
+++ b/pkgs/development/python-modules/aionanoleaf/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "aionanoleaf";
-  version = "0.0.2";
+  version = "0.0.3";
 
   disabled = pythonOlder "3.8";
 
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "milanmeu";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1fmzmbsmfsa1ixxcz8vckg8qmsip8y7gih1j23jrlfbjm9s5jf5p";
+    sha256 = "sha256-fUVpPxaeuvuw9ZX5fc2Jc/LdBDhCRdFlghvhSmBK/z0=";
   };
 
   propagatedBuildInputs = [
