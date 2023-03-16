From: "Janik H" <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtwirediff: add qtwayland to build inputs
Date: Thu, 16 Mar 2023 18:34:51 +0000
Message-ID: <221520.patch.3da9b47b928f@nixpkgs.nixlore.dev>
In-Reply-To: <221520@nixpkgs.nixlore.dev>
References: <221520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221520/commits/3da9b47b928fa1a5919fdd92b622374d17950433
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 see #174946
---
 pkgs/applications/networking/sniffers/qtwirediff/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/sniffers/qtwirediff/default.nix b/pkgs/applications/networking/sniffers/qtwirediff/default.nix
index 2b130aeb074f..bbeca8a747c2 100644
--- a/pkgs/applications/networking/sniffers/qtwirediff/default.nix
+++ b/pkgs/applications/networking/sniffers/qtwirediff/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , qtbase
 , qmake
+, qtwayland
 , wrapQtAppsHook
 , wireshark-cli
 }:
@@ -26,6 +27,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     qtbase
+    qtwayland
   ];
 
   installPhase = ''
