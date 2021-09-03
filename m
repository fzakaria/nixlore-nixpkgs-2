From: "Mikael Heino" <mikael@tuxera.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ntfs-3g: update homepage
Date: Fri, 03 Sep 2021 01:48:08 +0000
Message-ID: <136536.patch.6647b720f7fd@nixpkgs.nixlore.dev>
In-Reply-To: <136536@nixpkgs.nixlore.dev>
References: <136536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136536/commits/6647b720f7fda32f9eaa5f6ce83e84731b908ee8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7ca49a701a7b6a9b90738af132f6b57e4160facd)
---
 pkgs/tools/filesystems/ntfs-3g/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/ntfs-3g/default.nix b/pkgs/tools/filesystems/ntfs-3g/default.nix
index cc46161a3d86..de110f61dd81 100644
--- a/pkgs/tools/filesystems/ntfs-3g/default.nix
+++ b/pkgs/tools/filesystems/ntfs-3g/default.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     '';
 
   meta = with lib; {
-    homepage = "https://www.tuxera.com/community/open-source-ntfs-3g/";
+    homepage = "https://github.com/tuxera/ntfs-3g";
     description = "FUSE-based NTFS driver with full write support";
     maintainers = with maintainers; [ dezgeg ];
     platforms = with platforms; darwin ++ linux;
