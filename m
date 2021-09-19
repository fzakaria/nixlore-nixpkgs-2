From: "George" <horhik@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] Update pkgs/applications/audio/fabla/default.nix
Date: Sun, 19 Sep 2021 08:30:09 +0000
Message-ID: <138505.patch.0d9d5d50dd82@nixpkgs.nixlore.dev>
In-Reply-To: <138505@nixpkgs.nixlore.dev>
References: <138505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138505/commits/0d9d5d50dd8249c5eaf76cae338d50750d0c6176
X-GitHub-Login: Horhik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Bobby Rong <rjl931189261@126.com>
---
 pkgs/applications/audio/fabla/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/fabla/default.nix b/pkgs/applications/audio/fabla/default.nix
index d04f60452946..ddac7cf2bd46 100644
--- a/pkgs/applications/audio/fabla/default.nix
+++ b/pkgs/applications/audio/fabla/default.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     homepage = "http://openavproductions.com/fabla/"; 
     description = "LV2 drum sampler plugin instrument";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ prusnak horhik];
+    maintainers = with maintainers; [ prusnak horhik ];
     platforms = platforms.linux;
   };
 }
