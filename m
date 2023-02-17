From: "michaelBelsanti" <quasigod-io@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonup-qt: add michaelBelsanti as maintainer
Date: Fri, 17 Feb 2023 18:26:14 +0000
Message-ID: <216838.patch.3d139e113081@nixpkgs.nixlore.dev>
In-Reply-To: <216838@nixpkgs.nixlore.dev>
References: <216838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216838/commits/3d139e1130813f94ecc3a19856b12a3f029254b2
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/protonup-qt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/protonup-qt/default.nix b/pkgs/applications/misc/protonup-qt/default.nix
index 72997d1e09a3..0638a9d4efde 100644
--- a/pkgs/applications/misc/protonup-qt/default.nix
+++ b/pkgs/applications/misc/protonup-qt/default.nix
@@ -28,6 +28,6 @@ appimageTools.wrapType2 rec {
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     mainProgram = "protonup-qt";
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ michaelBelsanti ];
   };
 }
