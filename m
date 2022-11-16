From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fnott: Drop the unnecessary wlroots dependency
Date: Wed, 16 Nov 2022 05:44:12 +0000
Message-ID: <201453.patch.ae7980aced3a@nixpkgs.nixlore.dev>
In-Reply-To: <201453@nixpkgs.nixlore.dev>
References: <201453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201453/commits/ae7980aced3aa1c9080b0ce8f37b96d1bbf2c408
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fnott doesn't depend on wlroots and this produces the exact same binaries.
---
 pkgs/applications/misc/fnott/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/misc/fnott/default.nix b/pkgs/applications/misc/fnott/default.nix
index f01a2b5595a3..8c730a2b48b7 100644
--- a/pkgs/applications/misc/fnott/default.nix
+++ b/pkgs/applications/misc/fnott/default.nix
@@ -12,7 +12,6 @@
 , pixman
 , libpng
 , wayland
-, wlroots
 , dbus
 , fcft
 }:
@@ -43,7 +42,6 @@ stdenv.mkDerivation rec {
     pixman
     libpng
     wayland
-    wlroots
     dbus
     fcft
   ];
