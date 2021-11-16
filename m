From: "GOKOP" <igorbugajski@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] translate-shell: added missing dependency on hexdump
Date: Tue, 16 Nov 2021 23:13:43 +0000
Message-ID: <146322.patch.9e2669e4cdaf@nixpkgs.nixlore.dev>
In-Reply-To: <146322@nixpkgs.nixlore.dev>
References: <146322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146322/commits/9e2669e4cdafaa28d444793cfb9031188b2ead59
X-GitHub-Login: GOKOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
