From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.hourly-weather: 7.2.0 -> 7.3.0
Date: Sun, 13 Dec 2026 07:43:21 +0000
Message-ID: <601731.patch.834bce6aa958@nixpkgs.nixlore.dev>
In-Reply-To: <601731@nixpkgs.nixlore.dev>
References: <601731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601731/commits/834bce6aa95800074e94de1eec0823152305207d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/hourly-weather/package.nix      | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/hourly-weather/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/hourly-weather/package.nix
index 6b4d881fce6e..450b0b7d02a6 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/hourly-weather/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/hourly-weather/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "hourly-weather";
-  version = "7.2.0";
+  version = "7.3.0";
 
   src = fetchFromGitHub {
     owner = "decompil3d";
     repo = "lovelace-hourly-weather";
     rev = version;
-    hash = "sha256-Iy2PbGUe6ygMI6HzmlgLhK5jtnME5U5zIxt+6+sw0aY=";
+    hash = "sha256-hbaseZw/izOOR2LFd11LuqLfIBO2EhX4ZR/pclLt5yo=";
   };
 
-  npmDepsHash = "sha256-+tBcLc8YDvyfqyATy9NBblmqgZUsErNk0+mleqEEOdU=";
+  npmDepsHash = "sha256-yp86SSQl5/fuR1XAJCqdulP5+JyARjEi7E4olAzNa50=";
 
   env.CYPRESS_INSTALL_BINARY = "0";
 
