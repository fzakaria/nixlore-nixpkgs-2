From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] faust2jaqt: remove opencv2
Date: Tue, 20 Oct 2020 12:13:48 +0000
Message-ID: <101141.patch.5461c5f633b0@nixpkgs.nixlore.dev>
In-Reply-To: <101141@nixpkgs.nixlore.dev>
References: <101141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101141/commits/5461c5f633b0353e499e912b4f9e925fe84719ff
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's marked broken and it seems it wasn't needed in here in the first place.
https://github.com/NixOS/nixpkgs/commit/5e68d203f3f8abf8f928fb6788487b83e3a0e8ec
---
 pkgs/applications/audio/faust/faust2jaqt.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/audio/faust/faust2jaqt.nix b/pkgs/applications/audio/faust/faust2jaqt.nix
index 753208c54c25..76e4b5ce8dbb 100644
--- a/pkgs/applications/audio/faust/faust2jaqt.nix
+++ b/pkgs/applications/audio/faust/faust2jaqt.nix
@@ -1,6 +1,5 @@
 { faust
 , jack2Full
-, opencv2
 , qt4
 , libsndfile
 , alsaLib
@@ -18,7 +17,6 @@ faust.wrapWithBuildEnv {
 
   propagatedBuildInputs = [
     jack2Full
-    opencv2
     qt4
     libsndfile
     alsaLib
