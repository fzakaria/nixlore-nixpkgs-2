From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs: Enable Xaw3d by default
Date: Tue, 06 Sep 2022 20:32:28 +0000
Message-ID: <190056.patch.7aeff12e66ba@nixpkgs.nixlore.dev>
In-Reply-To: <190056@nixpkgs.nixlore.dev>
References: <190056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190056/commits/7aeff12e66ba830770fa0dbf34a2be8f262804a4
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a really small closure size increase and has nicer scroll bars for those that use them.
---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d2f6ac66b91..e50949aef8b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27150,7 +27150,6 @@ with pkgs;
   emacs28 = callPackage ../applications/editors/emacs/28.nix {
     # use override to enable additional features
     libXaw = xorg.libXaw;
-    Xaw3d = null;
     gconf = null;
     alsa-lib = null;
     acl = null;
