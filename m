From: "FPS" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] blop-plugins: fix license used
Date: Thu, 30 Dec 2021 22:37:47 +0000
Message-ID: <152820.patch.dd221da02a3f@nixpkgs.nixlore.dev>
In-Reply-To: <152820@nixpkgs.nixlore.dev>
References: <152820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152820/commits/dd221da02a3fde11af80a2f08eb1322f6b6ceb13
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/blop-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/blop-plugins/default.nix b/pkgs/applications/audio/blop-plugins/default.nix
index 6496813812a7..2051d9ac2d08 100644
--- a/pkgs/applications/audio/blop-plugins/default.nix
+++ b/pkgs/applications/audio/blop-plugins/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
         building synthesis networks.
     '';
     homepage = "http://blop.sourceforge.net/index.html";
-    license = licenses.gpl3;
+    license = licenses.gpl2Plus;
     maintainers = [ maintainers.fps ];
   };
 }
