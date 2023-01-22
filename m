From: "Budiman Jojo" <budimanjojo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlroots_0_16: 0.16.0 -> 0.16.1
Date: Sun, 22 Jan 2023 13:34:58 +0000
Message-ID: <212108.patch.cbcc0096a34a@nixpkgs.nixlore.dev>
In-Reply-To: <212108@nixpkgs.nixlore.dev>
References: <212108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212108/commits/cbcc0096a34ab39349b676b7306601cac8bbffe4
X-GitHub-Login: budimanjojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wlroots/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
index 761e97784013..9d03d193d81c 100644
--- a/pkgs/development/libraries/wlroots/default.nix
+++ b/pkgs/development/libraries/wlroots/default.nix
@@ -121,8 +121,8 @@ rec {
   };
 
   wlroots_0_16 = generic {
-    version = "0.16.0";
-    hash = "sha256-k7BFx1xvvsdCXNWX0XeZYwv8H/myk4p42i2Y6vjILqM=";
+    version = "0.16.1";
+    hash = "sha256-UyPN7zmytre4emwx/ztZ4JefXHwixPV6UEEqnhSLbIY=";
     extraBuildInputs = [ vulkan-loader ];
     extraNativeBuildInputs = [ glslang ];
     extraPatch = ''
