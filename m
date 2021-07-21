From: "Pasquale J Pulella" <39502640+PulellaP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Change link and hash for linux64
Date: Wed, 21 Jul 2021 22:56:30 +0000
Message-ID: <130996.patch.d95b52b9becf@nixpkgs.nixlore.dev>
In-Reply-To: <130996@nixpkgs.nixlore.dev>
References: <130996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130996/commits/d95b52b9becf918399309d6cfbf782855dd77a5c
X-GitHub-Login: PulellaP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed line 97 and 98 for the new download link for the 64 bit linux version of the tor broser bundle. You might want to check of I got the sha 256 hash correct, I have not done this before :). And the hash seams longer than I thought it should be. Also Long live the tor project!!
---
 .../networking/browsers/tor-browser-bundle-bin/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
index ca57c27ba50d..58b8d9051b15 100644
--- a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
+++ b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
@@ -94,8 +94,8 @@ let
 
   srcs = {
     x86_64-linux = fetchurl {
-      url = "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz";
-      sha256 = "16zk7d0sxm2j00vb002mjj38wxcxxlahnfdb9lmkmkfms9p9xfkb";
+      url = "https://www.torproject.org/dist/torbrowser/${version}/tor-browser-linux64-${version}_${lang}.tar.xz";
+      sha256 = "6bba9e6ed2d5cd3a2b4dab390b15ed9d758e86945500b0360052d4ae413bf39b";
     };
 
     i686-linux = fetchurl {
