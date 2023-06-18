From: "Liam Garriga" <liam@garriga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] Update pkgs/applications/video/miru/default.nix
Date: Sun, 18 Jun 2023 14:27:24 +0000
Message-ID: <238429.patch.0259a10d7724@nixpkgs.nixlore.dev>
In-Reply-To: <238429@nixpkgs.nixlore.dev>
References: <238429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238429/commits/0259a10d7724dfc734b0c6bae45130877eb9b0b2
X-GitHub-Login: LyonSyonII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Janik <80165193+Janik-Haag@users.noreply.github.com>
---
 pkgs/applications/video/miru/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/miru/default.nix b/pkgs/applications/video/miru/default.nix
index 8746688f6a80..8c341d4ac00b 100644
--- a/pkgs/applications/video/miru/default.nix
+++ b/pkgs/applications/video/miru/default.nix
@@ -6,7 +6,7 @@ appimageTools.wrapType2 rec {
 
   src = fetchurl {
     url = "${meta.homepage}/releases/download/v${version}/linux-Miru-${version}.AppImage";
-    hash = "0abc03c5a8cf9557309d054d2281b4267951f5d929c8ee11d4f015ed335ef2f2";
+    hash = "sha256-CrwDxajPlVcwnQVNIoG0JnlR9dkpyO4R1PAV7TNe8vI=";
   };
 
   extraInstallCommands =
