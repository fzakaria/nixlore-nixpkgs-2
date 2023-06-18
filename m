From: "Liam Garriga" <liam@garriga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] Update pkgs/applications/video/miru/default.nix
Date: Sun, 18 Jun 2023 14:27:21 +0000
Message-ID: <238429.patch.c748f80e9449@nixpkgs.nixlore.dev>
In-Reply-To: <238429@nixpkgs.nixlore.dev>
References: <238429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238429/commits/c748f80e944994d69cceec1d55075b1e32b21681
X-GitHub-Login: LyonSyonII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Janik <80165193+Janik-Haag@users.noreply.github.com>
---
 pkgs/applications/video/miru/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/miru/default.nix b/pkgs/applications/video/miru/default.nix
index d814b746d8a0..f578da01ff6e 100644
--- a/pkgs/applications/video/miru/default.nix
+++ b/pkgs/applications/video/miru/default.nix
@@ -5,7 +5,7 @@ appimageTools.wrapType2 rec {
   version = "3.11.6";
 
   src = fetchurl {
-    url = "${homepage}/releases/download/v${version}/${filename}";
+    url = "${homepage}/releases/download/v${version}/linux-Miru-${version}.AppImage";
     hash = "0abc03c5a8cf9557309d054d2281b4267951f5d929c8ee11d4f015ed335ef2f2";
   };
 
