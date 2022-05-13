From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/libraries/libde265/default.nix
Date: Fri, 13 May 2022 11:03:21 +0000
Message-ID: <172856.patch.efa0fa9e5896@nixpkgs.nixlore.dev>
In-Reply-To: <172856@nixpkgs.nixlore.dev>
References: <172856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172856/commits/efa0fa9e589688f2aa9965033862c3d16c1b40e4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Linus Heckemann <git@sphalerite.org>
(cherry picked from commit fe4ca85c970a7bbd1746869865040787a8e6a5ec)
---
 pkgs/development/libraries/libde265/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libde265/default.nix b/pkgs/development/libraries/libde265/default.nix
index a4cddb5a457b..1e16de3499d8 100644
--- a/pkgs/development/libraries/libde265/default.nix
+++ b/pkgs/development/libraries/libde265/default.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-    # CVE-2022-1253
     (fetchpatch {
+      name = "CVE-2022-1253.patch"
       url = "https://github.com/strukturag/libde265/commit/8e89fe0e175d2870c39486fdd09250b230ec10b8.patch";
       sha256 = "sha256-F1BOWFx9oXR2trM22atyD3AJ5x6vVfURQ/PTlYP2Ibg=";
     })
