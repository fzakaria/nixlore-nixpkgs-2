From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/libraries/ocl-icd/default.nix
Date: Sat, 11 Sep 2021 03:01:07 +0000
Message-ID: <137342.patch.5a410b21c92e@nixpkgs.nixlore.dev>
In-Reply-To: <137342@nixpkgs.nixlore.dev>
References: <137342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137342/commits/5a410b21c92ecffa83a5cc4131e0fd3d2c63e8e0
X-GitHub-Login: elliot-u410
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ocl-icd/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/ocl-icd/default.nix b/pkgs/development/libraries/ocl-icd/default.nix
index 7542596c9391..ad744f9efaa7 100644
--- a/pkgs/development/libraries/ocl-icd/default.nix
+++ b/pkgs/development/libraries/ocl-icd/default.nix
@@ -6,11 +6,9 @@
 , addOpenGLRunpath
 , autoreconfHook
 }:
-let
-  version = "2.3.1";
-in stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "ocl-icd";
-  inherit version;
+  version = "2.3.1";
 
   src = fetchFromGitHub {
     owner = "OCL-dev";
