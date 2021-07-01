From: =?utf-8?q?Mustafa_=C3=87al=C4=B1=C5=9Fkan?= <musfay@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vlc: 3.0.12 -> 3.0.16
Date: Thu, 01 Jul 2021 15:12:49 +0000
Message-ID: <128891.patch.0ac8a7adc19d@nixpkgs.nixlore.dev>
In-Reply-To: <128891@nixpkgs.nixlore.dev>
References: <128891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128891/commits/0ac8a7adc19d557f8e5853bddbda4ece32c2b0ab
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vlc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
index ed5976151301..6098aeba0514 100644
--- a/pkgs/applications/video/vlc/default.nix
+++ b/pkgs/applications/video/vlc/default.nix
@@ -24,11 +24,11 @@ with lib;
 
 stdenv.mkDerivation rec {
   pname = "${optionalString onlyLibVLC "lib"}vlc";
-  version = "3.0.12";
+  version = "3.0.16";
 
   src = fetchurl {
     url = "http://get.videolan.org/vlc/${version}/vlc-${version}.tar.xz";
-    sha256 = "0ygqihw2c5vvzv8950dlf7rdwz1cpz1668jgyja604ljibrmix7g";
+    sha256 = "sha256-/641/GT2JcF1Vx0jRrxfYge+mXYlF/FUI+dPGDmUEPY=";
   };
 
   # VLC uses a *ton* of libraries for various pieces of functionality, many of
