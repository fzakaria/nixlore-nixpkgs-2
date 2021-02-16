From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bindfs: gpl2 -> gpl2Only
Date: Tue, 16 Feb 2021 13:52:48 +0000
Message-ID: <113308.patch.9fa0c056de26@nixpkgs.nixlore.dev>
In-Reply-To: <113308@nixpkgs.nixlore.dev>
References: <113308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113308/commits/9fa0c056de268f67e9d058f6fba79f5fea946b8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/bindfs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/bindfs/default.nix b/pkgs/tools/filesystems/bindfs/default.nix
index cf1acfef4d87..4f2a3a42eb20 100644
--- a/pkgs/tools/filesystems/bindfs/default.nix
+++ b/pkgs/tools/filesystems/bindfs/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "A FUSE filesystem for mounting a directory to another location";
     homepage    = "https://bindfs.org";
-    license     = lib.licenses.gpl2;
+    license     = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ lovek323 ];
     platforms   = lib.platforms.unix;
   };
