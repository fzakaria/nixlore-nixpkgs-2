From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tonelib-gfx: fix meta.platforms
Date: Fri, 05 Nov 2021 10:21:02 +0000
Message-ID: <144728.patch.1d671484c791@nixpkgs.nixlore.dev>
In-Reply-To: <144728@nixpkgs.nixlore.dev>
References: <144728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144728/commits/1d671484c791e41034473dbf4f615493f940ffc3
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/tonelib-gfx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/tonelib-gfx/default.nix b/pkgs/applications/audio/tonelib-gfx/default.nix
index 108f39925b4f..a729f52ac3ee 100644
--- a/pkgs/applications/audio/tonelib-gfx/default.nix
+++ b/pkgs/applications/audio/tonelib-gfx/default.nix
@@ -53,6 +53,6 @@ stdenv.mkDerivation rec {
     homepage = "https://tonelib.net/";
     license = licenses.unfree;
     maintainers = with maintainers; [ dan4ik605743 orivej ];
-    platforms = [ "x86_64-linux" ];
+    platforms = platforms.linux;
   };
 }
