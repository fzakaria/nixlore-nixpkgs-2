From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencl-clhpp: 2.0.15 -> 2.0.16
Date: Sat, 12 Feb 2022 20:00:35 +0000
Message-ID: <159638.patch.b0b7cca2fe1b@nixpkgs.nixlore.dev>
In-Reply-To: <159638@nixpkgs.nixlore.dev>
References: <159638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159638/commits/b0b7cca2fe1b10b1f269f05c35212d34af17b23e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencl-clhpp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/opencl-clhpp/default.nix b/pkgs/development/libraries/opencl-clhpp/default.nix
index 8410aa4aa063..4d190dd56c65 100644
--- a/pkgs/development/libraries/opencl-clhpp/default.nix
+++ b/pkgs/development/libraries/opencl-clhpp/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "opencl-clhpp";
-  version = "2.0.15";
+  version = "2.0.16";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "OpenCL-CLHPP";
     rev = "v${version}";
-    sha256 = "sha256-A12GdevbMaO2QkGAk3VsXzwcDkF+6dEapse2xfdqzPM=";
+    sha256 = "sha256-b3eFVbMP1+LjmjcCAjAOb9A6OfXQP8fKQWfYVGYCgmc=";
   };
 
   nativeBuildInputs = [ cmake python3 ];
