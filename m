From: "Diego B. Fernandez" <2291571+diegobfernandez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uboot: 2022.10 -> 2023.01
Date: Wed, 26 Apr 2023 17:06:47 +0000
Message-ID: <228353.patch.f082c7570c3a@nixpkgs.nixlore.dev>
In-Reply-To: <228353@nixpkgs.nixlore.dev>
References: <228353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228353/commits/f082c7570c3a88c9b6181238338c99a7bd5de5e3
X-GitHub-Login: diegobfernandez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index b19b68fce75a..7f821c5a6337 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -24,10 +24,10 @@
 }:
 
 let
-  defaultVersion = "2023.01";
+  defaultVersion = "2023.04";
   defaultSrc = fetchurl {
     url = "ftp://ftp.denx.de/pub/u-boot/u-boot-${defaultVersion}.tar.bz2";
-    hash = "sha256-aUI7rTgPiaCRZjbonm3L0uRRLVhDCNki0QOdHkMxlQ8=";
+    hash = "sha256-4xyskVRf9BtxzsXYwir9aVZFzW4qRCzNrKzWBTQGk0E=";
   };
   buildUBoot = lib.makeOverridable ({
     version ? null
