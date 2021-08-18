From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tar2ext4: correct `meta.platforms` is already configured by `buildGoModule`
Date: Wed, 18 Aug 2021 12:47:34 +0000
Message-ID: <134650.patch.d4cc8ca3d315@nixpkgs.nixlore.dev>
In-Reply-To: <134650@nixpkgs.nixlore.dev>
References: <134650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134650/commits/d4cc8ca3d315a6af39f78bfc60c024686ba47dc5
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/filesystems/tar2ext4/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/filesystems/tar2ext4/default.nix b/pkgs/tools/filesystems/tar2ext4/default.nix
index 7e3049f1fbbd..bd173e7e5713 100644
--- a/pkgs/tools/filesystems/tar2ext4/default.nix
+++ b/pkgs/tools/filesystems/tar2ext4/default.nix
@@ -18,6 +18,5 @@ buildGoModule rec {
     description = "Convert a tar archive to an ext4 image";
     maintainers = with maintainers; [ qyliss ];
     license = licenses.mit;
-    platforms = platforms.all;
   };
 }
