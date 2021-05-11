From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/libraries/gdcm/default.nix
Date: Tue, 11 May 2021 22:31:25 +0000
Message-ID: <122654.patch.9e49b4343783@nixpkgs.nixlore.dev>
In-Reply-To: <122654@nixpkgs.nixlore.dev>
References: <122654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122654/commits/9e49b43437836713d2b3bfd01e493f4d434bd69f
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gdcm/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gdcm/default.nix b/pkgs/development/libraries/gdcm/default.nix
index f8c688583dab..9657b86947dd 100644
--- a/pkgs/development/libraries/gdcm/default.nix
+++ b/pkgs/development/libraries/gdcm/default.nix
@@ -36,8 +36,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = lib.optional enableVTK [
     vtk
-  ]
-  ++ lib.optional stdenv.isDarwin [
+  ] ++ lib.optional stdenv.isDarwin [
     ApplicationServices
     Cocoa
   ] ++ lib.optionals enablePython [ swig python ];
