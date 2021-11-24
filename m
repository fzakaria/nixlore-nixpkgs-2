From: "GOKOP" <igorbugajski@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] translate-shell: added missing dependency on hexdump
Date: Wed, 24 Nov 2021 13:50:44 +0000
Message-ID: <147259.patch.23b52cf64e1d@nixpkgs.nixlore.dev>
In-Reply-To: <147259@nixpkgs.nixlore.dev>
References: <147259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147259/commits/23b52cf64e1d3100da9b57120696e8bd356ce02d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9e2669e4cdafaa28d444793cfb9031188b2ead59)
---
 pkgs/applications/misc/translate-shell/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/translate-shell/default.nix b/pkgs/applications/misc/translate-shell/default.nix
index 319ba3643da4..957ab3de0b80 100644
--- a/pkgs/applications/misc/translate-shell/default.nix
+++ b/pkgs/applications/misc/translate-shell/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, curl, fribidi, rlwrap, gawk, groff, ncurses }:
+{ lib, stdenv, fetchFromGitHub, makeWrapper, curl, fribidi, rlwrap, gawk, groff, ncurses, hexdump }:
 
 stdenv.mkDerivation rec {
   pname = "translate-shell";
@@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
         rlwrap
         groff
         fribidi
+		hexdump
       ]}
   '';
 
