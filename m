From: "Christoph Neidahl" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] palemoon: Add libpulseaudio to wrapper
Date: Wed, 09 Sep 2020 06:29:43 +0000
Message-ID: <97508.patch.ddd5f56ed7c0@nixpkgs.nixlore.dev>
In-Reply-To: <97508@nixpkgs.nixlore.dev>
References: <97508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97508/commits/ddd5f56ed7c0dabcc413d1b7f6ced29d467364fc
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5ee5bbef844a0c9017682d2363c69ad37943a894)
---
 pkgs/applications/networking/browsers/palemoon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
index c59d23ecdba1..ef28e9234ed6 100644
--- a/pkgs/applications/networking/browsers/palemoon/default.nix
+++ b/pkgs/applications/networking/browsers/palemoon/default.nix
@@ -11,7 +11,7 @@
 
 let
 
-  libPath = lib.makeLibraryPath [ ffmpeg_3 ];
+  libPath = lib.makeLibraryPath [ ffmpeg_3 libpulseaudio ];
   gtkVersion = if withGTK3 then "3" else "2";
 
 in stdenv.mkDerivation rec {
