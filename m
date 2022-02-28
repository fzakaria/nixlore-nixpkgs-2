From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trilinos: 12.12.1 -> 13.2.0
Date: Mon, 28 Feb 2022 14:50:30 +0000
Message-ID: <162233.patch.1a5b1ee38261@nixpkgs.nixlore.dev>
In-Reply-To: <162233@nixpkgs.nixlore.dev>
References: <162233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162233/commits/1a5b1ee38261804981a439334070b32733cac2f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/trilinos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/trilinos/default.nix b/pkgs/development/libraries/science/math/trilinos/default.nix
index 19d2119622e9..2423ea3b0ddd 100644
--- a/pkgs/development/libraries/science/math/trilinos/default.nix
+++ b/pkgs/development/libraries/science/math/trilinos/default.nix
@@ -59,13 +59,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "trilinos";
-  version = "12.12.1"; # Xyce 7.4 requires version 12.12.1
+  version = "13.2.0"; # Xyce 7.4 requires version 13.2.0
 
   src = fetchFromGitHub {
     owner = "trilinos";
     repo = "Trilinos";
     rev = "${pname}-release-${lib.replaceStrings [ "." ] [ "-" ] version}";
-    sha256 = "sha256-Nqjr7RAlUHm6vs87a1P84Y7BIZEL0Vs/A1Z6dykfv+o=";
+    sha256 = "sha256-RwBUMNasVXV1L+hr3i0ms0p2DJju7v5tY/BjexIaLwU=";
   };
 
   nativeBuildInputs = [ cmake gfortran swig ];
