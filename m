From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/applications/misc/avalonia-ilspy/default.nix
Date: Wed, 20 Jul 2022 11:16:01 +0000
Message-ID: <182196.patch.b63d3e61dc0f@nixpkgs.nixlore.dev>
In-Reply-To: <182196@nixpkgs.nixlore.dev>
References: <182196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182196/commits/b63d3e61dc0f28186d7171cbd3498c3526178fe0
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/avalonia-ilspy/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
index 7e902d09e697..7defa48a8f6f 100644
--- a/pkgs/applications/misc/avalonia-ilspy/default.nix
+++ b/pkgs/applications/misc/avalonia-ilspy/default.nix
@@ -1,24 +1,22 @@
 { lib
 , stdenv
-
 , fetchzip
 , unzip
 , autoPatchelfHook
 , makeWrapper
 , makeDesktopItem
 , copyDesktopItems
-
 , lttng-ust
 , libkrb5
 , zlib
 , fontconfig
-
 , openssl_1_1
 , libX11
 , libICE
 , libSM
 , icu
 }:
+
 stdenv.mkDerivation rec {
   pname = "avalonia-ilspy";
   version = "7.2-rc";
