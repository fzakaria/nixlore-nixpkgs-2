From: "Weathercold" <weathercold.scr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iio-sensor-proxy: update homepage
Date: Sun, 02 Oct 2022 01:21:09 +0000
Message-ID: <194013.patch.d39b7af419fa@nixpkgs.nixlore.dev>
In-Reply-To: <194013@nixpkgs.nixlore.dev>
References: <194013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194013/commits/d39b7af419faed03c481982038996336cf0743cd
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The github repo is archived, change to gitlab.

(cherry picked from commit be28a3a7f7ec30766233ea9ec14bd6e17ce16743)
---
 pkgs/os-specific/linux/iio-sensor-proxy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/iio-sensor-proxy/default.nix b/pkgs/os-specific/linux/iio-sensor-proxy/default.nix
index 5f44622c5122..d2dd66056017 100644
--- a/pkgs/os-specific/linux/iio-sensor-proxy/default.nix
+++ b/pkgs/os-specific/linux/iio-sensor-proxy/default.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Proxy for sending IIO sensor data to D-Bus";
-    homepage = "https://github.com/hadess/iio-sensor-proxy";
+    homepage = "https://gitlab.freedesktop.org/hadess/iio-sensor-proxy";
     license = licenses.gpl3 ;
     maintainers = with maintainers; [ peterhoeg ];
     platforms = platforms.linux;
