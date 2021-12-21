From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/libraries/jellyfin-ffmpeg/default.nix
Date: Tue, 21 Dec 2021 18:50:45 +0000
Message-ID: <151617.patch.e6e91ba24b43@nixpkgs.nixlore.dev>
In-Reply-To: <151617@nixpkgs.nixlore.dev>
References: <151617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151617/commits/e6e91ba24b432a5004a829759513d231a46cc46e
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/jellyfin-ffmpeg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
index d4752483fc56..925e58d6a327 100644
--- a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
+++ b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
@@ -16,7 +16,7 @@
       patch -p1 < debian/patches/$file
     done
 
-    ${old.postPatch}
+    ${old.postPatch or ""}
   '';
 
   doCheck = false; # https://github.com/jellyfin/jellyfin-ffmpeg/issues/79
