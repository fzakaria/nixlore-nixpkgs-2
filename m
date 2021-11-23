From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] httpdirfs: add maintainer
Date: Tue, 23 Nov 2021 20:45:52 +0000
Message-ID: <147182.patch.01f48de097c9@nixpkgs.nixlore.dev>
In-Reply-To: <147182@nixpkgs.nixlore.dev>
References: <147182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147182/commits/01f48de097c9d5a54216244856b31f73ea861a72
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/httpdirfs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/httpdirfs/default.nix b/pkgs/tools/filesystems/httpdirfs/default.nix
index eefde7267921..2a71719e3d3c 100644
--- a/pkgs/tools/filesystems/httpdirfs/default.nix
+++ b/pkgs/tools/filesystems/httpdirfs/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     description = "A FUSE filesystem for HTTP directory listings";
     homepage = "https://github.com/fangfufu/httpdirfs";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ sbruder ];
+    maintainers = with maintainers; [ sbruder schnusch ];
     platforms = platforms.unix;
   };
 }
