From: "Will Cohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] qt5: remove stdenv from qt5-packages
Date: Mon, 13 Dec 2021 20:44:23 +0000
Message-ID: <150595.patch.a98370af81bd@nixpkgs.nixlore.dev>
In-Reply-To: <150595@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595/commits/a98370af81bd86f2ef3d2177536bb905b10af450
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/qt5-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 814d58dcd211..d9cc05afe713 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -9,7 +9,6 @@
 { lib
 , pkgs
 , qt5
-, stdenv
 }:
 
 (lib.makeScope pkgs.newScope ( self:
