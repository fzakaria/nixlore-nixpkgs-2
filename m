From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labplot: fix nix run .#labplot
Date: Mon, 08 May 2023 21:42:01 +0000
Message-ID: <230773.patch.e4d83f712908@nixpkgs.nixlore.dev>
In-Reply-To: <230773@nixpkgs.nixlore.dev>
References: <230773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230773/commits/e4d83f712908d31c544325972a712c9a91348a39
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/labplot/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/math/labplot/default.nix b/pkgs/applications/science/math/labplot/default.nix
index 11309392259d..0105148d9628 100644
--- a/pkgs/applications/science/math/labplot/default.nix
+++ b/pkgs/applications/science/math/labplot/default.nix
@@ -101,6 +101,7 @@ stdenv.mkDerivation rec {
     homepage = "https://labplot.kde.org";
     license = with licenses; [ asl20 bsd3 cc-by-30 cc0 gpl2Only gpl2Plus gpl3Only gpl3Plus lgpl3Plus mit ];
     maintainers = with maintainers; [ hqurve ];
+    mainProgram = "labplot2";
     platforms = platforms.unix;
   };
 }
