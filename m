From: "Zahrun" <zahrun@murena.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] relative path
Date: Mon, 08 May 2023 22:21:42 +0000
Message-ID: <230775.patch.c136052f53f7@nixpkgs.nixlore.dev>
In-Reply-To: <230775@nixpkgs.nixlore.dev>
References: <230775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230775/commits/c136052f53f743781983792d5d51ee6f90424f6e
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-backgroundremoval/default.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
index 8bbef64e1e0b..638d0785f4c8 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "--preset linux-x86_64"
-    "-DCMAKE_MODULE_PATH:PATH=/build/source/cmake"
+    "-DCMAKE_MODULE_PATH:PATH=${src}/cmake"
     "-DUSE_SYSTEM_ONNXRUNTIME=ON"
     "-DUSE_SYSTEM_OPENCV=ON"
     "-DDISABLE_ONNXRUNTIME_GPU=ON"
