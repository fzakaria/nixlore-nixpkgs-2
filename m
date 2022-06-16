From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] geant4: add veprbl to maintainers
Date: Thu, 16 Jun 2022 21:04:45 +0000
Message-ID: <177929.patch.10ca1b2864a4@nixpkgs.nixlore.dev>
In-Reply-To: <177929@nixpkgs.nixlore.dev>
References: <177929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177929/commits/10ca1b2864a4d012df02751d5e1b0494bed97e64
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/physics/geant4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/physics/geant4/default.nix b/pkgs/development/libraries/physics/geant4/default.nix
index 9b2fb80e3fe3..26363f9d497d 100644
--- a/pkgs/development/libraries/physics/geant4/default.nix
+++ b/pkgs/development/libraries/physics/geant4/default.nix
@@ -128,7 +128,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "http://www.geant4.org";
     license = licenses.g4sl;
-    maintainers = with maintainers; [ omnipotententity ];
+    maintainers = with maintainers; [ omnipotententity veprbl ];
     platforms = platforms.linux;
   };
 }
