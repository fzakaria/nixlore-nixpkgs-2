From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] wlroots 0.15: change meson attribute
Date: Sat, 01 Jan 2022 16:32:39 +0000
Message-ID: <153082.patch.cb7da00e3339@nixpkgs.nixlore.dev>
In-Reply-To: <153082@nixpkgs.nixlore.dev>
References: <153082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153082/commits/cb7da00e3339cff9c55a01028cd35c6b9b233b31
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meson 0.60 is the default now.
---
 pkgs/development/libraries/wlroots/0.15.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wlroots/0.15.nix b/pkgs/development/libraries/wlroots/0.15.nix
index a6c46f084ee7..5a93ada30a7b 100644
--- a/pkgs/development/libraries/wlroots/0.15.nix
+++ b/pkgs/development/libraries/wlroots/0.15.nix
@@ -10,7 +10,7 @@
 , libpng
 , libxkbcommon
 , mesa
-, meson_0_60
+, meson
 , ninja
 , pixman
 , pkg-config
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
   depsBuildBuild = [ pkg-config ];
 
   nativeBuildInputs = [
-    meson_0_60
+    meson
     ninja
     pkg-config
     wayland-scanner
