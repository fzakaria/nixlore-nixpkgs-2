From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: fix for us keyboard layouts
Date: Tue, 07 Jul 2020 19:49:57 +0000
Message-ID: <92629.patch.7ad984fa9752@nixpkgs.nixlore.dev>
In-Reply-To: <92629@nixpkgs.nixlore.dev>
References: <92629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92629/commits/7ad984fa97521479d535e1107b772ff5a0c02032
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/lutris/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
index fccb6ef49a9a..2b0e8fd2648a 100644
--- a/pkgs/applications/misc/lutris/default.nix
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -37,6 +37,7 @@
 , wine
 , fluidsynth
 , xorgserver
+, xorg
 }:
 
 let
@@ -55,6 +56,7 @@ let
     wine
     fluidsynth
     xorgserver
+    xorg.setxkbmap
   ];
 
   gstDeps = with gst_all_1; [
