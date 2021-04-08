From: "Tom Repetti" <trepetti@cs.columbia.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appimage-run: add missing dependency libxshmfence
Date: Thu, 08 Apr 2021 19:36:27 +0000
Message-ID: <118846.patch.f3f3f0c5dd8b@nixpkgs.nixlore.dev>
In-Reply-To: <118846@nixpkgs.nixlore.dev>
References: <118846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118846/commits/f3f3f0c5dd8bfdda11d43d5156f54c4df0431a16
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/appimage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 7659c9f42a10..3926a4940b80 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -129,6 +129,7 @@ rec {
       xorg.libXt
       xorg.libXmu
       xorg.libxcb
+      xorg.libxshmfence
       xorg.xcbutil
       xorg.xcbutilwm
       xorg.xcbutilimage
