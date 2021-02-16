From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bindfs: add lovesegfault to maintainers
Date: Tue, 16 Feb 2021 13:52:49 +0000
Message-ID: <113308.patch.7af939ddf2bd@nixpkgs.nixlore.dev>
In-Reply-To: <113308@nixpkgs.nixlore.dev>
References: <113308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113308/commits/7af939ddf2bd07397db2c98a9ce85ecefcdfa8a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/bindfs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/bindfs/default.nix b/pkgs/tools/filesystems/bindfs/default.nix
index 4f2a3a42eb20..12052100db32 100644
--- a/pkgs/tools/filesystems/bindfs/default.nix
+++ b/pkgs/tools/filesystems/bindfs/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     description = "A FUSE filesystem for mounting a directory to another location";
     homepage    = "https://bindfs.org";
     license     = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = with lib.maintainers; [ lovek323 lovesegfault ];
     platforms   = lib.platforms.unix;
   };
 }
