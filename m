From: "yvt" <i@yvt.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuse-7z-ng: set `meta.homepage`
Date: Fri, 07 Apr 2023 13:07:53 +0000
Message-ID: <225156.patch.69510f467e33@nixpkgs.nixlore.dev>
In-Reply-To: <225156@nixpkgs.nixlore.dev>
References: <225156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225156/commits/69510f467e33a48fd1ffd19f486671609c305a95
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/fuse-7z-ng/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/fuse-7z-ng/default.nix b/pkgs/tools/filesystems/fuse-7z-ng/default.nix
index d400891a2054..6aecd4022946 100644
--- a/pkgs/tools/filesystems/fuse-7z-ng/default.nix
+++ b/pkgs/tools/filesystems/fuse-7z-ng/default.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    inherit (src.homepage);
+    inherit (src.meta) homepage;
     description = "A FUSE-based filesystem that uses the p7zip library";
     longDescription = ''
       fuse-7z-ng is a FUSE file system that uses the p7zip
