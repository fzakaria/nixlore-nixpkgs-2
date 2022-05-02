From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] raspberrypi-eeprom: 2022-12-07 -> 2023-01-11
Date: Mon, 02 May 2022 19:56:55 +0000
Message-ID: <171308.patch.b20d3fa4e741@nixpkgs.nixlore.dev>
In-Reply-To: <171308@nixpkgs.nixlore.dev>
References: <171308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171308/commits/b20d3fa4e741f9b9df62e83a97e83763c9a2ba7c
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/raspberrypi-eeprom/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix b/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix
index 4cdec5eeb1fd..709b68596ce5 100644
--- a/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix
+++ b/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix
@@ -11,9 +11,9 @@
 }:
 
 let verinfo = {
-  version = "2022-12-07";
-  rev = "36886df55b9c9681f886b7f29039df7a02c3caa2";
-  hash = "sha256-/Q9zj/Hn/8S7bF1CN6ZCg705VYU+QUagNr4RNgZl+oA=";
+  version = "2023-01-11";
+  rev = "5129267f6a7da63bac8e79998002b5342890e01f";
+  hash = "sha256-ELTEeN0gsZhGPtLNJ1+SXc+pYmMKjcGlVtWjDICu6XU=";
 }; in
 stdenvNoCC.mkDerivation rec {
   pname = "raspberrypi-eeprom";
