From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] houdini: use libudev0-shim
Date: Mon, 30 Aug 2021 23:39:58 +0000
Message-ID: <136246.patch.259a56be4bdb@nixpkgs.nixlore.dev>
In-Reply-To: <136246@nixpkgs.nixlore.dev>
References: <136246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136246/commits/259a56be4bdb2da957006a4152678cde3494d810
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/houdini/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/houdini/default.nix b/pkgs/applications/misc/houdini/default.nix
index 81a5eddaf6ed..f55752a22923 100644
--- a/pkgs/applications/misc/houdini/default.nix
+++ b/pkgs/applications/misc/houdini/default.nix
@@ -5,7 +5,7 @@ buildFHSUserEnv rec {
 
   targetPkgs = pkgs: with pkgs; [
     libGLU libGL alsa-lib fontconfig zlib libpng dbus nss nspr expat pciutils
-    libxkbcommon libudev tbb
+    libxkbcommon libudev0-shim tbb
   ] ++ (with xorg; [
     libICE libSM libXmu libXi libXext libX11 libXrender libXcursor libXfixes
     libXrender libXcomposite libXdamage libXtst libxcb libXScrnSaver
