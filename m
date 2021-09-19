From: "George" <horhik@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] Update pkgs/applications/audio/fabla/default.nix description
Date: Sun, 19 Sep 2021 08:30:08 +0000
Message-ID: <138505.patch.f8290c8bb621@nixpkgs.nixlore.dev>
In-Reply-To: <138505@nixpkgs.nixlore.dev>
References: <138505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138505/commits/f8290c8bb621b498f6f6113878eaddf2c8f202e8
X-GitHub-Login: Horhik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Bobby Rong <rjl931189261@126.com>
---
 pkgs/applications/audio/fabla/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/fabla/default.nix b/pkgs/applications/audio/fabla/default.nix
index 295ea8e4ad83..d04f60452946 100644
--- a/pkgs/applications/audio/fabla/default.nix
+++ b/pkgs/applications/audio/fabla/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "http://openavproductions.com/fabla/"; 
-    description = "Fabla is an open-source LV2 drum sampler plugin instrument.";
+    description = "LV2 drum sampler plugin instrument";
     license = licenses.gpl2;
     maintainers = with maintainers; [ prusnak horhik];
     platforms = platforms.linux;
