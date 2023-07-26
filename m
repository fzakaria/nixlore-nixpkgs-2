From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iina: add meta.sourceProvenance
Date: Wed, 26 Jul 2023 17:22:39 +0000
Message-ID: <245568.patch.d721d226918a@nixpkgs.nixlore.dev>
In-Reply-To: <245568@nixpkgs.nixlore.dev>
References: <245568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245568/commits/d721d226918a20edcfae482260d5424444d567c9
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is not built from source, so mark it as such.
---
 pkgs/applications/video/iina/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/iina/default.nix b/pkgs/applications/video/iina/default.nix
index 20089630c87c..b1a6e5169227 100644
--- a/pkgs/applications/video/iina/default.nix
+++ b/pkgs/applications/video/iina/default.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
     description = "The modern media player for macOS";
     platforms = platforms.darwin;
     license = licenses.gpl3;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     maintainers = with maintainers; [ arkivm stepbrobd ];
   };
 }
