From: "Dmitry Bogatov" <github-v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/servers/gpm/default.nix
Date: Sat, 06 Nov 2021 17:09:31 +0000
Message-ID: <144909.patch.4a5ec84caa62@nixpkgs.nixlore.dev>
In-Reply-To: <144909@nixpkgs.nixlore.dev>
References: <144909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144909/commits/4a5ec84caa62facf9cd2bc0d483f604e76fc4728
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alyssa Ross <hi@alyssa.is>
---
 pkgs/servers/gpm/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/gpm/default.nix b/pkgs/servers/gpm/default.nix
index aae1d7281d6e..fd745da0f140 100644
--- a/pkgs/servers/gpm/default.nix
+++ b/pkgs/servers/gpm/default.nix
@@ -38,7 +38,6 @@ stdenv.mkDerivation rec {
     "--sysconfdir=/etc"
     "--localstatedir=/var"
     (if ncurses == null then "--without-curses" else "--with-curses")
-    (if stdenv.hostPlatform.isStatic then "--enable-shared=no" else "--enable-shared=yes")
   ];
 
   # Provide libgpm.so for compatability
