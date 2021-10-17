From: =?utf-8?q?Moritz_B=C3=B6hme?= <42215704+MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] synology-drive: removes qt5
Date: Sun, 17 Oct 2021 11:20:56 +0000
Message-ID: <141977.patch.db5acbc3b754@nixpkgs.nixlore.dev>
In-Reply-To: <141977@nixpkgs.nixlore.dev>
References: <141977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141977/commits/db5acbc3b754c9e146f4ac4e12812423834a8294
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/networking/synology-drive/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/synology-drive/default.nix b/pkgs/applications/networking/synology-drive/default.nix
index ef159133d1a9..4039e9f9d1ae 100644
--- a/pkgs/applications/networking/synology-drive/default.nix
+++ b/pkgs/applications/networking/synology-drive/default.nix
@@ -1,6 +1,6 @@
-{ lib, qt5, fetchurl, autoPatchelfHook, dpkg, glibc, gnome }:
+{ lib, fetchurl, autoPatchelfHook, dpkg, glibc, gnome }:
 
-qt5.mkDerivation rec {
+mkDerivation rec {
   pname = "synology-drive";
   subVersion = "12674";
   version = "3.0.1-${subVersion}";
