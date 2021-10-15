From: "notusknot" <notusknot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update Exodus version
Date: Fri, 15 Oct 2021 09:03:49 +0000
Message-ID: <141736.patch.332b4abc2f15@nixpkgs.nixlore.dev>
In-Reply-To: <141736@nixpkgs.nixlore.dev>
References: <141736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141736/commits/332b4abc2f15af679c204534efa6e74d1d90ee9c
X-GitHub-Login: notusknot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/exodus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/exodus/default.nix b/pkgs/applications/blockchains/exodus/default.nix
index 149b20d0dd21..0fbbd2a516d9 100644
--- a/pkgs/applications/blockchains/exodus/default.nix
+++ b/pkgs/applications/blockchains/exodus/default.nix
@@ -4,11 +4,11 @@ cups, vivaldi-ffmpeg-codecs, libpulseaudio, at-spi2-core, libxkbcommon, mesa }:
 
 stdenv.mkDerivation rec {
   pname = "exodus";
-  version = "21.8.19";
+  version = "21.10.11";
 
   src = fetchurl {
     url = "https://downloads.exodus.io/releases/${pname}-linux-x64-${version}.zip";
-    sha256 = "1ssacadx5hdxq0cljb869ds3d11i4fyy3qd5hzh8wk5mlpdnba6k";
+    sha256 = "57fc112e1e30e3523264fb56eae8ee3b3597bb4407487db3402f413195f35a81";
   };
 
   sourceRoot = ".";
