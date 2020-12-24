From: "nasirhm" <nasirhussainm14@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] brave: version updated: 1.16.76 -> 1.17.73
Date: Thu, 24 Dec 2020 16:31:54 +0000
Message-ID: <107542.patch.a7daa0f2a0b5@nixpkgs.nixlore.dev>
In-Reply-To: <107542@nixpkgs.nixlore.dev>
References: <107542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107542/commits/a7daa0f2a0b5d768eaa1e675b67e95216eb22a99
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version updated for Brave Browser from 1.16.76 to 1.17.73:

- Added a dependency for libxkbcommon.
- Updated SHA256 for the version bumped brave browser.

Signed-off-by: nasirhm <nasirhussainm14@gmail.com>
(cherry picked from commit 1f6d64de276c874e48f547f4ecb2760d209f2458)
---
 pkgs/applications/networking/browsers/brave/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index 613943cf15f9..4987988eb3e5 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -62,6 +62,7 @@ rpath = lib.makeLibraryPath [
   libdrm
   libpulseaudio
   libX11
+  libxkbcommon
   libXScrnSaver
   libXcomposite
   libXcursor
