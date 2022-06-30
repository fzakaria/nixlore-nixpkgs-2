From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] geant4: add geant4.passthru.enableQt
Date: Thu, 30 Jun 2022 15:28:34 +0000
Message-ID: <179719.patch.b7e50b7b2191@nixpkgs.nixlore.dev>
In-Reply-To: <179719@nixpkgs.nixlore.dev>
References: <179719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179719/commits/b7e50b7b21911385c9e50bf52fb54e033de692af
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/physics/geant4/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/physics/geant4/default.nix b/pkgs/development/libraries/physics/geant4/default.nix
index 958720be37a0..6c143de91a19 100644
--- a/pkgs/development/libraries/physics/geant4/default.nix
+++ b/pkgs/development/libraries/physics/geant4/default.nix
@@ -111,6 +111,8 @@ stdenv.mkDerivation rec {
       };
 
     tests = callPackage ./tests.nix {};
+
+    inherit enableQt;
   };
 
   # Set the myriad of envars required by Geant4 if we use a nix-shell.
