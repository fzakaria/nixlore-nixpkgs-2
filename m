From: "Tom Wieczorek" <tom@bibbu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appflowy: remove openssl_1_1 dependency
Date: Fri, 01 Sep 2023 08:56:04 +0000
Message-ID: <252733.patch.5cc3fd82094d@nixpkgs.nixlore.dev>
In-Reply-To: <252733@nixpkgs.nixlore.dev>
References: <252733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252733/commits/5cc3fd82094dffb1c0ec93f3122b7a40c2f0c81d
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's EOL and no longer required.
---
 pkgs/applications/office/appflowy/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/office/appflowy/default.nix b/pkgs/applications/office/appflowy/default.nix
index cb81715b05e3d..46d514187d52a 100644
--- a/pkgs/applications/office/appflowy/default.nix
+++ b/pkgs/applications/office/appflowy/default.nix
@@ -6,7 +6,6 @@
 , copyDesktopItems
 , makeDesktopItem
 , gtk3
-, openssl_1_1
 , xdg-user-dirs
 , keybinder3
 }:
@@ -29,7 +28,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     gtk3
-    openssl_1_1
     keybinder3
   ];
 
