From: "ners" <50560955+ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Apply suggested fix
Date: Wed, 25 Aug 2021 16:42:42 +0000
Message-ID: <135683.patch.370c0c32eb5d@nixpkgs.nixlore.dev>
In-Reply-To: <135683@nixpkgs.nixlore.dev>
References: <135683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135683/commits/370c0c32eb5dd5da50cc51c9d5e97f0cd480a228
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Christoph Neidahl <christoph.neidahl@gmail.com>
---
 pkgs/applications/editors/neovim/neovim-qt.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/neovim/neovim-qt.nix b/pkgs/applications/editors/neovim/neovim-qt.nix
index 926d75b8f6bb..5f5c8070b1cc 100644
--- a/pkgs/applications/editors/neovim/neovim-qt.nix
+++ b/pkgs/applications/editors/neovim/neovim-qt.nix
@@ -19,8 +19,8 @@ mkDerivation rec {
 
   buildInputs = [
     neovim.unwrapped # only used to generate help tags at build time
-    qt5.qtbase
-    qt5.qtsvg
+    qtbase
+    qtsvg
   ] ++ (with python3Packages; [
     jinja2 python msgpack
   ]);
