From: "Dmitry Bogatov" <github-v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/servers/gpm/default.nix
Date: Sat, 06 Nov 2021 17:09:32 +0000
Message-ID: <144909.patch.fc3db96f2bc2@nixpkgs.nixlore.dev>
In-Reply-To: <144909@nixpkgs.nixlore.dev>
References: <144909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144909/commits/fc3db96f2bc285130906f23442b9e7e068652ce8
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/gpm/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/servers/gpm/default.nix b/pkgs/servers/gpm/default.nix
index fd745da0f140..f132f98344a9 100644
--- a/pkgs/servers/gpm/default.nix
+++ b/pkgs/servers/gpm/default.nix
@@ -1,7 +1,5 @@
 { lib, stdenv, fetchFromGitHub, automake, autoconf, libtool, flex, bison, texinfo, fetchpatch, pkgsStatic
-
-# Optional Dependencies
-, ncurses ? null
+, withNcurses ? true, ncurses
 }:
 
 stdenv.mkDerivation rec {
