From: "Further" <55025025+ifurther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rrsync: clean unused part
Date: Sat, 05 Nov 2022 18:58:37 +0000
Message-ID: <199743.patch.24cff153163d@nixpkgs.nixlore.dev>
In-Reply-To: <199743@nixpkgs.nixlore.dev>
References: <199743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199743/commits/24cff153163def18a7bbe70aa45385a4264d5620
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c19c7d96c52c4b37e6c608e34d4159c93b84967e)
---
 pkgs/applications/networking/sync/rsync/rrsync.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/sync/rsync/rrsync.nix b/pkgs/applications/networking/sync/rsync/rrsync.nix
index 34e4b390f4a6..09f9ab22f335 100644
--- a/pkgs/applications/networking/sync/rsync/rrsync.nix
+++ b/pkgs/applications/networking/sync/rsync/rrsync.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, python3, rsync, fetchpatch }:
+{ stdenv, python3, rsync }:
 
 stdenv.mkDerivation {
   pname = "rrsync";
