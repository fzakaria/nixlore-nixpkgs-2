From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python38Packages.aiohue: 3.0.3 -> 3.0.4
Date: Mon, 13 Dec 2021 20:20:57 +0000
Message-ID: <150593.patch.e324b419d9e7@nixpkgs.nixlore.dev>
In-Reply-To: <150593@nixpkgs.nixlore.dev>
References: <150593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150593/commits/e324b419d9e7f3e3f3efb70985fed6e9a3ee006b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohue/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohue/default.nix b/pkgs/development/python-modules/aiohue/default.nix
index a4c6536308b9..ac17fe35cf1f 100644
--- a/pkgs/development/python-modules/aiohue/default.nix
+++ b/pkgs/development/python-modules/aiohue/default.nix
@@ -6,11 +6,11 @@
 
 buildPythonPackage rec {
   pname = "aiohue";
-  version = "3.0.3";
+  version = "3.0.4";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-ajDwA8zFBQdFeI3oUBBWQZA13PNust21BWxrsB7PcTQ=";
+    sha256 = "6020b2ef82664f346866a652e1e7da6575bdfd13f4e9d625af8fbab9b6ebab99";
   };
 
   propagatedBuildInputs = [
