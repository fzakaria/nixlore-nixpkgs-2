From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <fdschonborn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] budgie.budgie-desktop: 10.7.1 -> 10.7.2
Date: Wed, 26 Apr 2023 23:58:24 +0000
Message-ID: <228428.patch.b49a7333f613@nixpkgs.nixlore.dev>
In-Reply-To: <228428@nixpkgs.nixlore.dev>
References: <228428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228428/commits/b49a7333f613f56d841ff168ae4c7bd4dac3d434
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <fdschonborn@gmail.com>
---
 pkgs/desktops/budgie/budgie-desktop/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/budgie/budgie-desktop/default.nix b/pkgs/desktops/budgie/budgie-desktop/default.nix
index 252f4cbd38d4..439a9fe23f27 100644
--- a/pkgs/desktops/budgie/budgie-desktop/default.nix
+++ b/pkgs/desktops/budgie/budgie-desktop/default.nix
@@ -36,14 +36,14 @@
 
 stdenv.mkDerivation rec {
   pname = "budgie-desktop";
-  version = "10.7.1";
+  version = "10.7.2";
 
   src = fetchFromGitHub {
     owner = "BuddiesOfBudgie";
     repo = pname;
     rev = "v${version}";
     fetchSubmodules = true;
-    sha256 = "sha256-ww65J9plixbxFza6xCfaz1WYtT9giKkLVH1XYxH41+0=";
+    hash = "sha256-fd3B2DMZxCI4Gb9mwdACjIPydKghXx8IkhFpMS/Clps=";
   };
 
   nativeBuildInputs = [
@@ -67,6 +67,7 @@ stdenv.mkDerivation rec {
     gnome.gnome-bluetooth_1_0
     gnome.gnome-settings-daemon
     gnome.mutter
+    gnome.zenity
     graphene
     gtk3
     ibus
