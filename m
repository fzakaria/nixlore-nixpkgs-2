From: "Redstarfighter" <westlyroots@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update to 3.1.7
Date: Tue, 04 Apr 2023 05:12:20 +0000
Message-ID: <224587.patch.e47e9fcbf654@nixpkgs.nixlore.dev>
In-Reply-To: <224587@nixpkgs.nixlore.dev>
References: <224587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224587/commits/e47e9fcbf65444dabe9de79c72edc8f2d6351d9e
X-GitHub-Login: westlyroots
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package has been out of date for a while. I am new to pushing updates like this, but I thought I'd take the time to rectify this.
---
 .../networking/instant-messengers/armcord/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/armcord/default.nix b/pkgs/applications/networking/instant-messengers/armcord/default.nix
index 692603558804..c0c80a929f55 100644
--- a/pkgs/applications/networking/instant-messengers/armcord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/armcord/default.nix
@@ -39,7 +39,7 @@
 
 stdenv.mkDerivation rec {
   pname = "armcord";
-  version = "3.1.6";
+  version = "3.1.7";
 
   src =
     let
@@ -48,11 +48,11 @@ stdenv.mkDerivation rec {
       {
         x86_64-linux = fetchurl {
           url = "${base}/v${version}/ArmCord_${version}_amd64.deb";
-          sha256 = "sha256-xCwAkRtsFmGOIyCftjNqUsaw7/PcxSgWGqW/D1NhC5M=";
+          sha256 = "sha256-WmPR+c36HKvpsV7T3VQ4scUX5SswqqwofXsJD1Aza+w=";
         };
         aarch64-linux = fetchurl {
           url = "${base}/v${version}/ArmCord_${version}_arm64.deb";
-          sha256 = "sha256-ka8hwHhMVTXNS1rktTs3yXfXnyxSmRt41IE8z/ftUVc=";
+          sha256 = "sha256-5r3F1ip2arMB+7FLJUd1tnFL5+Qz7xGrPJg6/I21zio=";
         };
       }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
