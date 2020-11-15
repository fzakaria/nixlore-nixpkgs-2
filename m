From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x265: fix URL of patch
Date: Sun, 15 Nov 2020 14:20:45 +0000
Message-ID: <103903.patch.449922941981@nixpkgs.nixlore.dev>
In-Reply-To: <103903@nixpkgs.nixlore.dev>
References: <103903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103903/commits/449922941981337bfed5fe8c549a849c73de73bf
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x265 project changed repositoroies from
https://bitbucket.org/multicoreware/x265 to
https://bitbucket.org/multicoreware/x265_git
so the URL of the patch has to be adjusted.
Fortunately the hash remains the same.
---
 pkgs/development/libraries/x265/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
index 48ed6cf46802..d7e7ebd651b1 100644
--- a/pkgs/development/libraries/x265/default.nix
+++ b/pkgs/development/libraries/x265/default.nix
@@ -36,7 +36,7 @@ let
   patches = [
     # Fix build on ARM (#406)
     (fetchpatch {
-      url = "https://bitbucket.org/multicoreware/x265/issues/attachments/406/multicoreware/x265/1527562952.26/406/X265-2.8-asm-primitives.patch";
+      url = "https://bitbucket.org/multicoreware/x265_git/issues/attachments/406/multicoreware/x265_git/1599791236.73/406/X265-2.8-asm-primitives.patch";
       sha256 = "1vf8bpl37gbd9dcbassgkq9i0rp24qm3bl6hx9zv325174bn402v";
     })
   ];
