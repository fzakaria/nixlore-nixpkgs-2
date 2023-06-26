From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] pkgs/build-support/fetchurl/mirrors.nix: add tde
Date: Mon, 26 Jun 2023 15:11:15 +0000
Message-ID: <239953.patch.a064db892576@nixpkgs.nixlore.dev>
In-Reply-To: <239953@nixpkgs.nixlore.dev>
References: <239953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239953/commits/a064db892576c2fde5042a1dc404654128969412
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/mirrors.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index af0468b3e494..32f03ae24d0d 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -284,6 +284,18 @@
     "ftp://ftp.funet.fi/pub/unix/shells/tcsh/old/"
   ];
 
+  # Trinity Desktop Environment
+  # Mirrorlist taken from https://www.trinitydesktop.org/mirrorstatus.php
+  tde = [
+    "https://mirror.ppa.trinitydesktop.org/trinity/"
+    "https://tde-mirror.yosemite.net/trinity/"
+    "http://kuiper.mirrorservice.org/sites/trinitydesktop.org/trinity/"
+    "http://copernicus.mirrorservice.org/sites/trinitydesktop.org/trinity/"
+    "http://ftp.fau.de/trinity/"
+    "http://tde-mirror-01.inet-design.com/trinity/"
+    "http://mirror.nasutek.com/trinity/"
+  ];
+
   # XFCE
   xfce = [
     "https://archive.xfce.org/"
