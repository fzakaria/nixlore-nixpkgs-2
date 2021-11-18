From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Update pkgs/servers/misc/airsonic-advanced/default.nix
Date: Thu, 18 Nov 2021 09:57:59 +0000
Message-ID: <146476.patch.873c850284cd@nixpkgs.nixlore.dev>
In-Reply-To: <146476@nixpkgs.nixlore.dev>
References: <146476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146476/commits/873c850284cdaddb6d8d7a184c1c440d05926f27
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/misc/airsonic-advanced/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/misc/airsonic-advanced/default.nix b/pkgs/servers/misc/airsonic-advanced/default.nix
index 96b3761afa38..eccf05b0a8ca 100644
--- a/pkgs/servers/misc/airsonic-advanced/default.nix
+++ b/pkgs/servers/misc/airsonic-advanced/default.nix
@@ -21,7 +21,7 @@ stdenvNoCC.mkDerivation rec {
   meta = with lib; {
     description = "Personal media streamer";
     homepage = "https://github.com/airsonic-advanced/airsonic-advanced";
-    license = lib.licenses.gpl3;
+    license = licenses.gpl3;
     platforms = platforms.all;
     maintainers = with maintainers; [ disassembler pinpox ];
   };
