From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] s/sourceTypes/source-types/
Date: Mon, 30 May 2022 17:45:25 +0000
Message-ID: <175502.patch.f5a494da7a3f@nixpkgs.nixlore.dev>
In-Reply-To: <175502@nixpkgs.nixlore.dev>
References: <175502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175502/commits/f5a494da7a3fb8385cd687dbda6d65c64a22e39c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/googleearth-pro/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
index 6fc8456bea24..6a7092b6f688 100644
--- a/pkgs/applications/misc/googleearth-pro/default.nix
+++ b/pkgs/applications/misc/googleearth-pro/default.nix
@@ -116,7 +116,7 @@ mkDerivation rec {
     description = "A world sphere viewer";
     homepage = "https://www.google.com/earth/";
     license = licenses.unfree;
-    sourceProvenance = with lib.source-types; [ binaryNativeCode ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with maintainers; [ friedelino shamilton ];
     platforms = platforms.linux;
     knownVulnerabilities = [ "Includes vulnerable bundled libraries." ];
