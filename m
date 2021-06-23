From: "Tom Repetti" <trepetti@cs.columbia.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klayout: add qtwayland for Wayland support
Date: Wed, 23 Jun 2021 22:36:19 +0000
Message-ID: <127959.patch.8875dc4db760@nixpkgs.nixlore.dev>
In-Reply-To: <127959@nixpkgs.nixlore.dev>
References: <127959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127959/commits/8875dc4db760372bde3c94df3a7a3ba8368b1793
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/klayout/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/klayout/default.nix b/pkgs/applications/misc/klayout/default.nix
index d1326848d2d6..4b41ccd5e047 100644
--- a/pkgs/applications/misc/klayout/default.nix
+++ b/pkgs/applications/misc/klayout/default.nix
@@ -1,5 +1,5 @@
 { lib, mkDerivation, fetchFromGitHub, fetchpatch
-, python3, ruby, qtbase, qtmultimedia, qttools, qtxmlpatterns
+, python3, ruby, qtbase, qtmultimedia, qttools, qtxmlpatterns, qtwayland
 , which, perl, makeWrapper
 }:
 
@@ -30,6 +30,7 @@ mkDerivation rec {
     qtmultimedia
     qttools
     qtxmlpatterns
+    qtwayland
   ];
 
   buildPhase = ''
