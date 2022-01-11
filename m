From: "Melle" <MelleB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amdvlk: fix repo hash
Date: Tue, 11 Jan 2022 13:57:43 +0000
Message-ID: <154562.patch.440d5beb320a@nixpkgs.nixlore.dev>
In-Reply-To: <154562@nixpkgs.nixlore.dev>
References: <154562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154562/commits/440d5beb320a78f145ec0c0e5040d1ff1e7b05e0
X-GitHub-Login: MelleB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repo hash was fixed in stable, but not unstable. Refs:
- https://github.com/NixOS/nixpkgs/commit/f0ed9541586dbc2209501b9cdce876c703336e88
- https://github.com/NixOS/nixpkgs/pull/153339
---
 pkgs/development/libraries/amdvlk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/amdvlk/default.nix b/pkgs/development/libraries/amdvlk/default.nix
index 89187f65273e..1ccb32005470 100644
--- a/pkgs/development/libraries/amdvlk/default.nix
+++ b/pkgs/development/libraries/amdvlk/default.nix
@@ -28,7 +28,7 @@ in stdenv.mkDerivation rec {
     name = "${pname}-src";
     manifest = "https://github.com/GPUOpen-Drivers/AMDVLK.git";
     rev = "refs/tags/v-${version}";
-    sha256 = "9HKkpWbDiSqMI1KraIXnFioEnTYFh6Sddtm72vZMsK4=";
+    sha256 = "M+58gJjP33yOuq6RYN73HG7wACPaYRz7WFC/AFFGMzw=";
   };
 
   buildInputs = [
