From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mate.libmatekbd: Fix darwin build
Date: Sat, 13 May 2023 04:25:04 +0000
Message-ID: <231596.patch.fba4bcd99f94@nixpkgs.nixlore.dev>
In-Reply-To: <231596@nixpkgs.nixlore.dev>
References: <231596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231596/commits/fba4bcd99f94809001f1e7d58c5181df267199c6
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/219011673/nixlog/3
---
 pkgs/desktops/mate/libmatekbd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/mate/libmatekbd/default.nix b/pkgs/desktops/mate/libmatekbd/default.nix
index b05a477f02e5..901d1c6bfffa 100644
--- a/pkgs/desktops/mate/libmatekbd/default.nix
+++ b/pkgs/desktops/mate/libmatekbd/default.nix
@@ -3,7 +3,7 @@
 , fetchurl
 , pkg-config
 , gettext
-, gtk3
+, gtk3-x11
 , libxklavier
 , mateUpdateScript
 }:
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    gtk3
+    gtk3-x11
     libxklavier
   ];
 
