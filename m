From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/57] Update pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
Date: Fri, 13 Aug 2021 01:56:40 +0000
Message-ID: <133695.patch.2ba7bc5fb8e3@nixpkgs.nixlore.dev>
In-Reply-To: <133695@nixpkgs.nixlore.dev>
References: <133695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133695/commits/2ba7bc5fb8e399cb4d1c07dc47f0a0e28ec51187
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
(cherry picked from commit 82003f428c6c4a6912781545067d5da4bff4881a)
---
 .../editors/emacs/elisp-packages/elpa-packages.nix             | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
index cefed111f4fd..69db13fec19e 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
@@ -32,9 +32,8 @@ self: let
   };
 
   elpaBuild = import ../../../../build-support/emacs/elpa.nix {
-    inherit lib stdenv texinfo writeText;
+    inherit lib stdenv texinfo writeText gcc;
     inherit (self) emacs;
-    inherit gcc;
   };
 
   generateElpa = lib.makeOverridable ({
