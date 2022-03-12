From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geant4: 11.0.0 -> 11.0.1
Date: Sat, 12 Mar 2022 13:50:29 +0000
Message-ID: <163841.patch.4853b2e0edb5@nixpkgs.nixlore.dev>
In-Reply-To: <163841@nixpkgs.nixlore.dev>
References: <163841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163841/commits/4853b2e0edb5545e88e26c738e3ce42489105121
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/physics/geant4/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/physics/geant4/default.nix b/pkgs/development/libraries/physics/geant4/default.nix
index 6f29b5909810..f547b198411a 100644
--- a/pkgs/development/libraries/physics/geant4/default.nix
+++ b/pkgs/development/libraries/physics/geant4/default.nix
@@ -49,12 +49,12 @@ let
 in
 
 stdenv.mkDerivation rec {
-  version = "11.0.0";
+  version = "11.0.1";
   pname = "geant4";
 
   src = fetchurl{
     url = "https://cern.ch/geant4-data/releases/geant4-v${version}.tar.gz";
-    sha256 = "sha256-PMin350/8ceiGmLS6zoQvhX2uxWNOTI78yEzScnvdbk=";
+    sha256 = "sha256-PpsOaLAGwd3Yxfbe0IT82AKaVo7NDkUCbX74GN9GoCs=";
   };
 
   cmakeFlags = [
