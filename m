From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p3x-onenote: 2020.10.111 -> 2023.4.113
Date: Sun, 15 Jan 2023 03:53:12 +0000
Message-ID: <210819.patch.01575ae0bdab@nixpkgs.nixlore.dev>
In-Reply-To: <210819@nixpkgs.nixlore.dev>
References: <210819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210819/commits/01575ae0bdab7da63553201a45b0d533df96ed47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/p3x-onenote/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/p3x-onenote/default.nix b/pkgs/applications/office/p3x-onenote/default.nix
index 1653e9ec8223..ab3414133a3f 100644
--- a/pkgs/applications/office/p3x-onenote/default.nix
+++ b/pkgs/applications/office/p3x-onenote/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, appimageTools, desktop-file-utils, fetchurl }:
 
 let
-  version = "2020.10.111";
+  version = "2023.4.113";
   name = "p3x-onenote-${version}";
 
   plat = {
@@ -17,7 +17,7 @@ let
     armv7l-linux = "172m2d94zzm8q61pvnjy01cl5fg11ad9hfh1han0gycnv3difniy";
     i386-linux = "12m0i5sb15sbysp5fvhbj4k36950m7kpjr12n88r5fpkyh13ihsp";
     i686-linux = "12m0i5sb15sbysp5fvhbj4k36950m7kpjr12n88r5fpkyh13ihsp";
-    x86_64-linux = "0bn48r55l5dh8zcf8ijh3z6hlyp3s6fvfyqc1csvnslm63dfkzcq";
+    x86_64-linux = "sha256-R52E59kBKwDUb2k1cBhlL2Y3Kwt4i4aMb7kBVUZdcDc=";
   }.${stdenv.hostPlatform.system};
 
   src = fetchurl {
