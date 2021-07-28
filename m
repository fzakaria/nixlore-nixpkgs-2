From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/radio/unixcw/default.nix
Date: Wed, 28 Jul 2021 12:58:42 +0000
Message-ID: <131816.patch.921ca9ab16c8@nixpkgs.nixlore.dev>
In-Reply-To: <131816@nixpkgs.nixlore.dev>
References: <131816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131816/commits/921ca9ab16c8e1275e2b6b83a22d3b97f71976e4
X-GitHub-Login: rbrewer123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/radio/unixcw/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/radio/unixcw/default.nix b/pkgs/applications/radio/unixcw/default.nix
index 756ab235de14..0d352609cf0d 100644
--- a/pkgs/applications/radio/unixcw/default.nix
+++ b/pkgs/applications/radio/unixcw/default.nix
@@ -1,4 +1,5 @@
-{lib, mkDerivation, fetchurl, libpulseaudio, alsa-lib , pkg-config, qt5}:
+{ lib, mkDerivation, fetchurl, libpulseaudio, alsa-lib , pkg-config, qtbase }:
+
 mkDerivation rec {
   pname = "unixcw";
   version = "3.5.1";
