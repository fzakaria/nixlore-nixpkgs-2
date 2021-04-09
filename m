From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/audio/distrho/default.nix
Date: Fri, 09 Apr 2021 20:29:38 +0000
Message-ID: <118928.patch.41eb9d6a8554@nixpkgs.nixlore.dev>
In-Reply-To: <118928@nixpkgs.nixlore.dev>
References: <118928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118928/commits/41eb9d6a8554a0df80b2d4b05a130cdddef3a08d
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/distrho/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/distrho/default.nix b/pkgs/applications/audio/distrho/default.nix
index ff23b6ac8911..dbe6bdeee424 100644
--- a/pkgs/applications/audio/distrho/default.nix
+++ b/pkgs/applications/audio/distrho/default.nix
@@ -92,7 +92,7 @@ stdenv.mkDerivation rec {
         vitalium
         wolpertinger
     '';
-    license = with licenses; [ gpl2Only gpl3Onlu gpl2Plus lgpl2Plus lgpl3Only mit ];
+    license = with licenses; [ gpl2Only gpl3Only gpl2Plus lgpl2Plus lgpl3Only mit ];
     maintainers = [ maintainers.goibhniu ];
     platforms = [ "x86_64-linux" ];
   };
