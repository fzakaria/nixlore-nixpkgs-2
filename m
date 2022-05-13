From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/libraries/libde265/default.nix
Date: Fri, 13 May 2022 11:03:22 +0000
Message-ID: <172856.patch.bb91af5e4b78@nixpkgs.nixlore.dev>
In-Reply-To: <172856@nixpkgs.nixlore.dev>
References: <172856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172856/commits/bb91af5e4b78a5b2dd97eaf23a94e1bd2b5e08c5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0bc6dafb12b79112a695c7027fa6c3d0f97ab917)
---
 pkgs/development/libraries/libde265/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libde265/default.nix b/pkgs/development/libraries/libde265/default.nix
index 1e16de3499d8..762fe1765fd2 100644
--- a/pkgs/development/libraries/libde265/default.nix
+++ b/pkgs/development/libraries/libde265/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   patches = [
     (fetchpatch {
-      name = "CVE-2022-1253.patch"
+      name = "CVE-2022-1253.patch";
       url = "https://github.com/strukturag/libde265/commit/8e89fe0e175d2870c39486fdd09250b230ec10b8.patch";
       sha256 = "sha256-F1BOWFx9oXR2trM22atyD3AJ5x6vVfURQ/PTlYP2Ibg=";
     })
