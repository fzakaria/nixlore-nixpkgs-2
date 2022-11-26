From: "DavidCrompton1192@gmail.com" <DavidCrompton1192@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Fix hashes (branches changed)
Date: Sat, 26 Nov 2022 06:04:05 +0000
Message-ID: <202981.patch.67b5cb80865b@nixpkgs.nixlore.dev>
In-Reply-To: <202981@nixpkgs.nixlore.dev>
References: <202981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202981/commits/67b5cb80865b3085236bb340e596d8945558fff0
X-GitHub-Login: CyborgPotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/coin-clp/default.nix | 2 +-
 pkgs/development/libraries/coin-osi/default.nix | 2 +-
 pkgs/tools/graphics/alicevision/default.nix     | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/coin-clp/default.nix b/pkgs/development/libraries/coin-clp/default.nix
index 7ccf8f350dae..56910c4b5174 100644
--- a/pkgs/development/libraries/coin-clp/default.nix
+++ b/pkgs/development/libraries/coin-clp/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     repo = "clp";
     rev = "4da587acebc65343faafea8a134c9f251efab5b9";
     deepClone = true;
-    sha256 = "txkbKGVJCH4kJR8sESPZihch8gyyzWUeYfuTANgZjHY=";
+    sha256 = "BWAb73afq+OJsMDCerzulkPaR37Gf1wSOP5N3DGUGtI=";
   };
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/development/libraries/coin-osi/default.nix b/pkgs/development/libraries/coin-osi/default.nix
index 396ca4fbbb28..d07368c2c321 100644
--- a/pkgs/development/libraries/coin-osi/default.nix
+++ b/pkgs/development/libraries/coin-osi/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     repo = "osi";
     rev = "52bafbabf8d29bcfd57818f0dd50ee226e01db7f";
     deepClone = true;
-    sha256 = "V29t8oPk0u7UFyMu76U4B8YhxLh85PdHj4QDOHXFlm0=";
+    sha256 = "r0CJghpokKR9X7Y+2pQ+JZcgDhL78QGlJ3zw+8zV3q0=";
   };
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/tools/graphics/alicevision/default.nix b/pkgs/tools/graphics/alicevision/default.nix
index 60354463f40d..d777806c3257 100644
--- a/pkgs/tools/graphics/alicevision/default.nix
+++ b/pkgs/tools/graphics/alicevision/default.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     rev = "672fb43cea53bbf07b262f0e3ee618c62aec2f9b";
     deepClone = true;
     fetchSubmodules = true;
-    sha256 = "DDvHpqSIt6fbH1tufP21iVxtJl6CNE1ppZ2KMDn4t8c=";
+    sha256 = "cuCyK07gSbDF3ZfThMF2Fp6CNgGkgRXsF8ZZJvZyO1c=";
   };
   nativeBuildInputs = [
     cmake
