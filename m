From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/make-iso9660-image: add zstd argument
Date: Tue, 09 Jun 2020 06:21:15 +0000
Message-ID: <89883.patch.9d74cd30fc06@nixpkgs.nixlore.dev>
In-Reply-To: <89883@nixpkgs.nixlore.dev>
References: <89883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89883/commits/9d74cd30fc063315e3fc1daa02157b37d3f34e6a
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-iso9660-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/make-iso9660-image.nix b/nixos/lib/make-iso9660-image.nix
index be8ad9912db0..5fc52a5e760a 100644
--- a/nixos/lib/make-iso9660-image.nix
+++ b/nixos/lib/make-iso9660-image.nix
@@ -1,4 +1,4 @@
-{ stdenv, closureInfo, xorriso, syslinux
+{ stdenv, closureInfo, xorriso, syslinux, zstd
 
 , # The file name of the resulting ISO image.
   isoName ? "cd.iso"
