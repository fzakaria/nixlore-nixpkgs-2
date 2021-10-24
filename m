From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/compilers/unison/default.nix
Date: Sun, 24 Oct 2021 14:29:09 +0000
Message-ID: <142751.patch.b63554651444@nixpkgs.nixlore.dev>
In-Reply-To: <142751@nixpkgs.nixlore.dev>
References: <142751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142751/commits/b63554651444af03defc48cd9c5436e5cd8f0bf9
X-GitHub-Login: reimeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/unison/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/unison/default.nix b/pkgs/development/compilers/unison/default.nix
index 6c8d0854e03f..025fc8c3fa7d 100644
--- a/pkgs/development/compilers/unison/default.nix
+++ b/pkgs/development/compilers/unison/default.nix
@@ -33,8 +33,8 @@ stdenv.mkDerivation rec {
     mv ucm $out/bin
     mv ui $out/ui
     wrapProgram $out/bin/ucm \
-    	 --prefix PATH ":" "${lib.makeBinPath [ less ]}" \
-    	 --set UCM_WEB_UI "$out/ui"
+      --prefix PATH ":" "${lib.makeBinPath [ less ]}" \
+      --set UCM_WEB_UI "$out/ui"
   '';
 
   meta = with lib; {
