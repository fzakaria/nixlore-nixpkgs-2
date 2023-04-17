From: "Magnus Bergmark" <github@mange.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-emoji: 3.1.0 -> 3.2.0
Date: Mon, 17 Apr 2023 21:10:24 +0000
Message-ID: <226715.patch.9b233b8fd3a8@nixpkgs.nixlore.dev>
In-Reply-To: <226715@nixpkgs.nixlore.dev>
References: <226715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226715/commits/9b233b8fd3a870042beb8f1493ea84bf0fc96d04
X-GitHub-Login: Mange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Mange/rofi-emoji/releases/tag/v3.2.0
---
 pkgs/applications/misc/rofi-emoji/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/rofi-emoji/default.nix b/pkgs/applications/misc/rofi-emoji/default.nix
index 293f214b6073..6d6682713855 100644
--- a/pkgs/applications/misc/rofi-emoji/default.nix
+++ b/pkgs/applications/misc/rofi-emoji/default.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation rec {
   pname = "rofi-emoji";
-  version = "3.1.0";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "Mange";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-YMQG0XO6zVei6GfBdgI7jtB7px12e+xvOMxZ1QHf5kQ=";
+    sha256 = "sha256-P7AHLwqicKYj5I0Rl9B5mdD/v9iW9aihkNo7enonRF4=";
   };
 
   patches = [
