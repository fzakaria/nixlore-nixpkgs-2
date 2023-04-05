From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia-thrust: 1.16.0 -> 2.1.0
Date: Wed, 05 Apr 2023 20:33:10 +0000
Message-ID: <224868.patch.03990c27e0a2@nixpkgs.nixlore.dev>
In-Reply-To: <224868@nixpkgs.nixlore.dev>
References: <224868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224868/commits/03990c27e0a2f77e92645e7e1b44fb357f926fc0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nvidia-thrust/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/nvidia-thrust/default.nix b/pkgs/development/libraries/nvidia-thrust/default.nix
index 679b2c61c45a..d5177c85d6dc 100644
--- a/pkgs/development/libraries/nvidia-thrust/default.nix
+++ b/pkgs/development/libraries/nvidia-thrust/default.nix
@@ -25,7 +25,7 @@ assert builtins.elem hostSystem [ "CPP" "OMP" "TBB" ];
 
 let
   pname = "nvidia-thrust";
-  version = "1.16.0";
+  version = "2.1.0";
 
   inherit (cudaPackages) backendStdenv cudaFlags;
   cudaCapabilities = map cudaFlags.dropDot cudaFlags.cudaCapabilities;
@@ -55,7 +55,7 @@ stdenv.mkDerivation {
     repo = "thrust";
     rev = version;
     fetchSubmodules = true;
-    hash = "sha256-/EyznxWKuHuvHNjq+SQg27IaRbtkjXR2zlo2YgCWmUQ=";
+    hash = "sha256-U9WgRZva7R/bNOF5VZTvIwIQDQDD3/bRO08j2TPLl9Q=";
   };
 
   # NVIDIA's "compiler hacks" seem like work-arounds for legacy toolchains and
