From: "SuperSamus" <40663462+SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] Revert "amdvlk: 2022.Q2.2 -> 2022.Q2.3"
Date: Thu, 07 Jul 2022 05:22:24 +0000
Message-ID: <180424.patch.3248f32201ed@nixpkgs.nixlore.dev>
In-Reply-To: <180424@nixpkgs.nixlore.dev>
References: <180424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180424/commits/3248f32201edaae264bc746e7992d22bdc81bfaf
X-GitHub-Login: IceCodeNew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/amdvlk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/amdvlk/default.nix b/pkgs/development/libraries/amdvlk/default.nix
index 54bd91db3ae8..cafa505da621 100644
--- a/pkgs/development/libraries/amdvlk/default.nix
+++ b/pkgs/development/libraries/amdvlk/default.nix
@@ -22,13 +22,13 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "amdvlk";
-  version = "2022.Q2.3";
+  version = "2022.Q2.2";
 
   src = fetchRepoProject {
     name = "${pname}-src";
     manifest = "https://github.com/GPUOpen-Drivers/AMDVLK.git";
     rev = "refs/tags/v-${version}";
-    sha256 = "Yd2juNdSP8TdSX9j/iXsC2xrIRzDEuXJbms91AqwjEc=";
+    sha256 = "4LV6g2snT1usY+Ic9Hb/IwXAJQ97I9DigZCah6mwewA=";
   };
 
   buildInputs = [
