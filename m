From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpa_supplicant: 2.12 -> 2.12.2
Date: Sun, 13 Dec 2026 04:33:19 +0000
Message-ID: <601671.patch.24a7f527182f@nixpkgs.nixlore.dev>
In-Reply-To: <601671@nixpkgs.nixlore.dev>
References: <601671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601671/commits/24a7f527182f6c265231923ddb54ec88a342e3ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wpa_supplicant/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wp/wpa_supplicant/package.nix b/pkgs/by-name/wp/wpa_supplicant/package.nix
index 49f144995205..4daa1800d259 100644
--- a/pkgs/by-name/wp/wpa_supplicant/package.nix
+++ b/pkgs/by-name/wp/wpa_supplicant/package.nix
@@ -17,13 +17,13 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.12";
+  version = "2.12.2";
 
   pname = "wpa_supplicant";
 
   src = fetchurl {
     url = "https://w1.fi/releases/wpa_supplicant-${finalAttrs.version}.tar.gz";
-    hash = "sha256-COI5N+FtAVXlXKsrUfUfvhDYChqpHE4VRCZFBZtzfvY=";
+    hash = "sha256-aTVculQYsb7vuwqx3uhRathjsZq6uUKyJTW2zREwEsU=";
   };
 
   patches = [
