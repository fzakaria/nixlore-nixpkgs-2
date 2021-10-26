From: "notusknot" <notusknot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] exodus: 20.8.19 -> 21.10.25
Date: Tue, 26 Oct 2021 20:46:47 +0000
Message-ID: <143047.patch.c46f2c018996@nixpkgs.nixlore.dev>
In-Reply-To: <143047@nixpkgs.nixlore.dev>
References: <143047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143047/commits/c46f2c0189966bc553fb951419b01972a166fc04
X-GitHub-Login: notusknot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/exodus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/blockchains/exodus/default.nix b/pkgs/applications/blockchains/exodus/default.nix
index 0fbbd2a516d9..39d13189e8e6 100644
--- a/pkgs/applications/blockchains/exodus/default.nix
+++ b/pkgs/applications/blockchains/exodus/default.nix
@@ -4,11 +4,11 @@ cups, vivaldi-ffmpeg-codecs, libpulseaudio, at-spi2-core, libxkbcommon, mesa }:
 
 stdenv.mkDerivation rec {
   pname = "exodus";
-  version = "21.10.11";
+  version = "21.10.25";
 
   src = fetchurl {
     url = "https://downloads.exodus.io/releases/${pname}-linux-x64-${version}.zip";
-    sha256 = "57fc112e1e30e3523264fb56eae8ee3b3597bb4407487db3402f413195f35a81";
+    sha256 = "a85ddda4e73dfadddbb77cf9bc84c30fc6b893ead46367d702976bbf4da5afa4";
   };
 
   sourceRoot = ".";
