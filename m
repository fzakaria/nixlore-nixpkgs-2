From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdeltachat: enable WebP support
Date: Mon, 10 May 2021 08:48:10 +0000
Message-ID: <122430.patch.18a8eb9e41a6@nixpkgs.nixlore.dev>
In-Reply-To: <122430@nixpkgs.nixlore.dev>
References: <122430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122430/commits/18a8eb9e41a65d52804c932aa572a81352a7cc07
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://git.sr.ht/~link2xt/kdeltachat/commit/d0a05f9ca3e1db51aed0285cbf4fcc5d64d05833.
---
 .../networking/instant-messengers/kdeltachat/default.nix        | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/kdeltachat/default.nix b/pkgs/applications/networking/instant-messengers/kdeltachat/default.nix
index 84b6f7ecb37e..ae567daec36f 100644
--- a/pkgs/applications/networking/instant-messengers/kdeltachat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/kdeltachat/default.nix
@@ -6,6 +6,7 @@
 , pkg-config
 , kirigami2
 , libdeltachat
+, qtimageformats
 , qtmultimedia
 }:
 
@@ -29,6 +30,7 @@ mkDerivation rec {
   buildInputs = [
     kirigami2
     libdeltachat
+    qtimageformats
     qtmultimedia
   ];
 
