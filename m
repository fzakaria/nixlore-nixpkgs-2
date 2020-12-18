From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/sfeed/default.nix
Date: Fri, 18 Dec 2020 22:11:07 +0000
Message-ID: <107173.patch.7a8f5d059b5f@nixpkgs.nixlore.dev>
In-Reply-To: <107173@nixpkgs.nixlore.dev>
References: <107173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107173/commits/7a8f5d059b5f855ba103cf9d233348b30ef25cc1
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/misc/sfeed/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/sfeed/default.nix b/pkgs/tools/misc/sfeed/default.nix
index 2b87f45a18e5..6f205db432f4 100644
--- a/pkgs/tools/misc/sfeed/default.nix
+++ b/pkgs/tools/misc/sfeed/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit }:
+{ stdenv, lib, fetchgit }:
 
 stdenv.mkDerivation rec {
   pname = "sfeed";
