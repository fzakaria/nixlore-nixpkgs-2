From: "Falco Peijnenburg" <falco.peijnenburg@channable.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove inactive maintainer lluchs
Date: Sun, 16 Jul 2023 10:34:21 +0000
Message-ID: <243786.patch.ef2752b8068a@nixpkgs.nixlore.dev>
In-Reply-To: <243786@nixpkgs.nixlore.dev>
References: <243786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243786/commits/ef2752b8068af39d6be9cc995a2e166cf182ef7d
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix b/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix
index 7dfb435aad5a..5e49e35313ea 100644
--- a/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix
+++ b/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     homepage    = "https://ffmpeg.org/";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license     = licenses.lgpl21;
-    maintainers = with maintainers; [ betaboon cawilliamson lluchs fptje ];
+    maintainers = with maintainers; [ betaboon cawilliamson fptje ];
     platforms   = [ "x86_64-linux" ];
   };
 }
