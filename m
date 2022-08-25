From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obconf: improve code layout
Date: Thu, 25 Aug 2022 07:50:43 +0000
Message-ID: <188266.patch.e193ece45d57@nixpkgs.nixlore.dev>
In-Reply-To: <188266@nixpkgs.nixlore.dev>
References: <188266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188266/commits/e193ece45d579d8e4ce63f86ac0e3a96132d38a7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/obconf/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/X11/obconf/default.nix b/pkgs/tools/X11/obconf/default.nix
index 8b6e12bd378d..28b50d5c52e5 100644
--- a/pkgs/tools/X11/obconf/default.nix
+++ b/pkgs/tools/X11/obconf/default.nix
@@ -1,5 +1,16 @@
-{ lib, stdenv, fetchgit, autoreconfHook, pkg-config, gtk3, openbox,
-  imlib2, libxml2, libstartup_notification, wrapGAppsHook, libSM }:
+{ lib
+, stdenv
+, fetchgit
+, autoreconfHook
+, pkg-config
+, wrapGAppsHook
+, gtk3
+, imlib2
+, libSM
+, libstartup_notification
+, libxml2
+, openbox
+}:
 
 stdenv.mkDerivation rec {
   pname = "obconf";
