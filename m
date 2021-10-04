From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] intel-media-driver: add comment to patch
Date: Mon, 04 Oct 2021 13:53:25 +0000
Message-ID: <140484.patch.e7c126fba7b1@nixpkgs.nixlore.dev>
In-Reply-To: <140484@nixpkgs.nixlore.dev>
References: <140484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140484/commits/e7c126fba7b1b1ecb82a3e469b20d9c0f8b159d4
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/intel-media-driver/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/intel-media-driver/default.nix b/pkgs/development/libraries/intel-media-driver/default.nix
index 4dfc43853661..c6271b13a855 100644
--- a/pkgs/development/libraries/intel-media-driver/default.nix
+++ b/pkgs/development/libraries/intel-media-driver/default.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
+    # fix platform detection
     (fetchpatch {
       url = "https://salsa.debian.org/multimedia-team/intel-media-driver-non-free/-/raw/master/debian/patches/0002-Remove-settings-based-on-ARCH.patch";
       sha256 = "sha256-f4M0CPtAVf5l2ZwfgTaoPw7sPuAP/Uxhm5JSHEGhKT0=";
