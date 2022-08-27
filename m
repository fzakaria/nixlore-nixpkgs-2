From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fire: 0.9.9 -> 1.0.0.3
Date: Sat, 27 Aug 2022 16:34:55 +0000
Message-ID: <188515.patch.53457fb5e3d9@nixpkgs.nixlore.dev>
In-Reply-To: <188515@nixpkgs.nixlore.dev>
References: <188515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188515/commits/53457fb5e3d9a0e105aad3a437ddb3c7146c7270
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/fire/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/fire/default.nix b/pkgs/applications/audio/fire/default.nix
index e726e6d91ca6..77007e81f3fb 100644
--- a/pkgs/applications/audio/fire/default.nix
+++ b/pkgs/applications/audio/fire/default.nix
@@ -29,14 +29,14 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "fire";
-  version = "0.9.9";
+  version = "1.0.0.3";
 
   src = fetchFromGitHub {
     owner = "jerryuhoo";
     repo = "Fire";
     rev = "v${version}";
     fetchSubmodules = true;
-    sha256 = "sha256-HOXkoX5CjWFdWGP8ngzPgAJ3KKSZ10aKF3CIh4rGRpw=";
+    sha256 = "sha256-X3pzTrNd0G6BouCDkr3dukQTFDzZ7qblIYxFQActKGE=";
   };
 
   patches = [
