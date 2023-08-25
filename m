From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] white space
Date: Fri, 25 Aug 2023 21:50:56 +0000
Message-ID: <251459.patch.648492c9d28d@nixpkgs.nixlore.dev>
In-Reply-To: <251459@nixpkgs.nixlore.dev>
References: <251459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251459/commits/648492c9d28d233ad523dc9d58e029f3c872bf5e
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/remnote/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/remnote/default.nix b/pkgs/applications/misc/remnote/default.nix
index 7f8ddcc73bd30..1e2bbf3ea2de6 100644
--- a/pkgs/applications/misc/remnote/default.nix
+++ b/pkgs/applications/misc/remnote/default.nix
@@ -25,7 +25,7 @@ let
     mimeTypes = [ "x-scheme-handler/remnote" "x-scheme-handler/rn" ];
   };
 in
-stdenv.mkDerivation { 
+stdenv.mkDerivation {
   inherit pname version src;
   dontUnpack = true;
   dontConfigure = true;
@@ -39,7 +39,7 @@ stdenv.mkDerivation {
     mkdir -p $out/share/pixmaps
     install ${icon} $out/share/pixmaps/remnote.png
     runHook postInstall
-  ''; 
+  '';
   meta = with lib; {
     description = "A note-taking application focused on learning and productivity";
     homepage = "https://remnote.com/";
