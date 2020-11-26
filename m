From: "Kamus Hadenes" <kamus@hadenes.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pro.nix
Date: Thu, 26 Nov 2020 08:12:42 +0000
Message-ID: <104997.patch.ba3b78c8c228@nixpkgs.nixlore.dev>
In-Reply-To: <104997@nixpkgs.nixlore.dev>
References: <104997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104997/commits/ba3b78c8c228a3806587f8ecb3721b3423bd5828
X-GitHub-Login: kamushadenes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/instant-messengers/rambox/pro.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/rambox/pro.nix b/pkgs/applications/networking/instant-messengers/rambox/pro.nix
index 56f3da185d0d..3cdf1339e3bf 100644
--- a/pkgs/applications/networking/instant-messengers/rambox/pro.nix
+++ b/pkgs/applications/networking/instant-messengers/rambox/pro.nix
@@ -1,7 +1,7 @@
-{ autoPatchelfHook, electron_4, fetchurl, makeDesktopItem, makeWrapper, nodePackages, nss, stdenv, xdg_utils, xorg }:
+{ autoPatchelfHook, electron_7, fetchurl, makeDesktopItem, makeWrapper, nodePackages, nss, stdenv, xdg_utils, xorg }:
 
 let
-  electron = electron_4;
+  electron = electron_7;
 in
 stdenv.mkDerivation rec {
   pname = "rambox-pro";
