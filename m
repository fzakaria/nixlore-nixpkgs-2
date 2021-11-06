From: "Dmitry Bogatov" <kaction@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/servers/gpm/default.nix
Date: Sat, 06 Nov 2021 17:09:30 +0000
Message-ID: <144909.patch.46df16cbe65d@nixpkgs.nixlore.dev>
In-Reply-To: <144909@nixpkgs.nixlore.dev>
References: <144909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144909/commits/46df16cbe65d3f9bec738eb03f33c870fdbaabf2
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/gpm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/gpm/default.nix b/pkgs/servers/gpm/default.nix
index 139abee5494b..aae1d7281d6e 100644
--- a/pkgs/servers/gpm/default.nix
+++ b/pkgs/servers/gpm/default.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation rec {
   '';
 
   passthru.tests.static = pkgsStatic.gpm;
+
   meta = with lib; {
     homepage = "https://www.nico.schottelius.org/software/gpm/";
     description = "A daemon that provides mouse support on the Linux console";
