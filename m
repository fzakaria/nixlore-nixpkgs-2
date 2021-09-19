From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/filesystems/kio-fuse/default.nix
Date: Sun, 19 Sep 2021 05:15:21 +0000
Message-ID: <138492.patch.2d28b801c3bb@nixpkgs.nixlore.dev>
In-Reply-To: <138492@nixpkgs.nixlore.dev>
References: <138492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138492/commits/2d28b801c3bb2e0aa8e0d77ca91a1155bcc1da13
X-GitHub-Login: sledgehammervampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/kio-fuse/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/filesystems/kio-fuse/default.nix b/pkgs/tools/filesystems/kio-fuse/default.nix
index 5cc9c31f3f17..a68165956eb3 100644
--- a/pkgs/tools/filesystems/kio-fuse/default.nix
+++ b/pkgs/tools/filesystems/kio-fuse/default.nix
@@ -5,7 +5,6 @@
 , extra-cmake-modules
 , kio
 , fuse3
-, ...
 }:
 
 mkDerivation rec {
