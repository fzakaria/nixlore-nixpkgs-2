From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] wireplumber: 0.4.10 -> 0.4.11
Date: Sat, 24 Sep 2022 09:45:09 +0000
Message-ID: <192742.patch.ca31abf2145a@nixpkgs.nixlore.dev>
In-Reply-To: <192742@nixpkgs.nixlore.dev>
References: <192742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192742/commits/ca31abf2145aac44438d3486a4dd68c34a19323d
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 75ec318b8000e5adfe27015607afffab346d72b5)
Signed-off-by: Domen Kožar <domen@dev.si>
(cherry picked from commit af1387db3bfcabd0ade71237195513d5f3f98238)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 pkgs/development/libraries/pipewire/wireplumber.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pipewire/wireplumber.nix b/pkgs/development/libraries/pipewire/wireplumber.nix
index f7b26d2809ad..6600e50f25ad 100644
--- a/pkgs/development/libraries/pipewire/wireplumber.nix
+++ b/pkgs/development/libraries/pipewire/wireplumber.nix
@@ -26,7 +26,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "wireplumber";
-  version = "0.4.10";
+  version = "0.4.11";
 
   outputs = [ "out" "dev" ] ++ lib.optional enableDocs "doc";
 
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     owner = "pipewire";
     repo = "wireplumber";
     rev = version;
-    sha256 = "sha256-Z5Uqjw05SdEU9bGLuhdS+hDv7Fgqx4oW92k4AG1p3Ug=";
+    sha256 = "sha256-3NrzOsL0MekxMMXCFubEkazzSWFNsjUsX8n2ECcr7yY=";
   };
 
   nativeBuildInputs = [
