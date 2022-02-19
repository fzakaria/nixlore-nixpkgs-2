From: "Forkk" <contact@forkk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] multimc: set binary name back to `multimc`
Date: Sat, 19 Feb 2022 21:56:15 +0000
Message-ID: <160960.patch.bdbebc331d88@nixpkgs.nixlore.dev>
In-Reply-To: <160960@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960/commits/bdbebc331d8812afdb6255b42d8ea65a2fda2c2a
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not affect the package name, just the name of the binary in
the PATH.
---
 pkgs/games/multimc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
index 730c00046aab..c1548de3df43 100644
--- a/pkgs/games/multimc/default.nix
+++ b/pkgs/games/multimc/default.nix
@@ -72,7 +72,7 @@ jvmSymlinks = stdenv.mkDerivation rec {
 };
 in
 buildFHSUserEnv {
-  name = "multimc-bin";
+  name = "multimc";
   targetPkgs = pkgs: with pkgs; with xorg; [
     # MultiMC and direct dependencies.
     multimc qt5.full zlib
