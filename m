From: "Liam Garriga" <liam@garriga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] Update pkgs/applications/video/miru/default.nix
Date: Sun, 18 Jun 2023 14:27:20 +0000
Message-ID: <238429.patch.480860f46fb6@nixpkgs.nixlore.dev>
In-Reply-To: <238429@nixpkgs.nixlore.dev>
References: <238429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238429/commits/480860f46fb6b9504f4ca9acd964e9d8638274b3
X-GitHub-Login: LyonSyonII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Janik <80165193+Janik-Haag@users.noreply.github.com>
---
 pkgs/applications/video/miru/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/applications/video/miru/default.nix b/pkgs/applications/video/miru/default.nix
index 30e8acda7f61..d814b746d8a0 100644
--- a/pkgs/applications/video/miru/default.nix
+++ b/pkgs/applications/video/miru/default.nix
@@ -1,13 +1,4 @@
 { appimageTools, lib, fetchurl }:
-let
-  pname = "miru";
-  version = "3.11.6";
-  sha256 = "0abc03c5a8cf9557309d054d2281b4267951f5d929c8ee11d4f015ed335ef2f2";
-  description = "Bittorrent streaming software for cats. Stream anime torrents, real-time with no waiting for downloads (If xdg-open isn't working on login, try using ungoogled-chromium)";
-  homepage = "https://github.com/ThaUnknown/miru/";
-  license = lib.licenses.gpl3Only;
-  filename = "linux-Miru-${version}.AppImage";
-in
 appimageTools.wrapType2 rec {
   pname = "miru";
   name = pname;
