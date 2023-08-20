From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages.myconnpy: 8.0.18+matrix.1 -> 8.0.33
Date: Sun, 20 Aug 2023 11:22:44 +0000
Message-ID: <250336.patch.8b2f34f7e9df@nixpkgs.nixlore.dev>
In-Reply-To: <250336@nixpkgs.nixlore.dev>
References: <250336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250336/commits/8b2f34f7e9df1b0b367c541203caf50e67e05c9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/addons/myconnpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/myconnpy/default.nix b/pkgs/applications/video/kodi/addons/myconnpy/default.nix
index 5a649b70413e..dac308ab5837 100644
--- a/pkgs/applications/video/kodi/addons/myconnpy/default.nix
+++ b/pkgs/applications/video/kodi/addons/myconnpy/default.nix
@@ -2,11 +2,11 @@
 buildKodiAddon rec {
   pname = "myconnpy";
   namespace = "script.module.myconnpy";
-  version = "8.0.18+matrix.1";
+  version = "8.0.33";
 
   src = fetchzip {
     url = "https://mirrors.kodi.tv/addons/nexus/${namespace}/${namespace}-${version}.zip";
-    sha256 = "sha256-E1S1EThukF3noU4LC6MDQseRQhSsZr/9qnPSxH/Do7M=";
+    sha256 = "sha256-NlLMq9RAdWu8rVsMc0FDe1HmQiVp5T7iBXbIH7HB5bI=";
   };
 
   passthru = {
