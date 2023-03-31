From: "Charles Zhang" <chzh4769@colorado.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/games/anki/bin.nix
Date: Fri, 31 Mar 2023 19:51:38 +0000
Message-ID: <224124.patch.052d58934700@nixpkgs.nixlore.dev>
In-Reply-To: <224124@nixpkgs.nixlore.dev>
References: <224124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224124/commits/052d58934700a81b270edc148c76e50e8ce90956
X-GitHub-Login: chz101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Norbert Melzer <timmelzer@gmail.com>
---
 pkgs/games/anki/bin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
index 76da2825571a..cb07fcde442b 100644
--- a/pkgs/games/anki/bin.nix
+++ b/pkgs/games/anki/bin.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, lib, buildFHSUserEnv, appimageTools, writeShellScript, anki, undmg, zstd, commandLineArgs ? "" }:
+{ fetchurl, stdenv, lib, buildFHSUserEnv, appimageTools, writeShellScript, anki, undmg, zstd, commandLineArgs ? [] }:
 
 let
   pname = "anki-bin";
