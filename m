From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] raspberrypifw-master: 2022-11-15 -> 2022-12-19
Date: Mon, 02 May 2022 19:56:51 +0000
Message-ID: <171308.patch.750e9810c8f6@nixpkgs.nixlore.dev>
In-Reply-To: <171308@nixpkgs.nixlore.dev>
References: <171308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171308/commits/750e9810c8f6c894e4d4a8358a25db0fa110f6ad
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firmware/raspberrypi/master.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/raspberrypi/master.nix b/pkgs/os-specific/linux/firmware/raspberrypi/master.nix
index ca21668effdf..369c1a75e84f 100644
--- a/pkgs/os-specific/linux/firmware/raspberrypi/master.nix
+++ b/pkgs/os-specific/linux/firmware/raspberrypi/master.nix
@@ -1,9 +1,9 @@
 { lib, stdenvNoCC, fetchFromGitHub }:
 
 let verinfo = {
-  version = "2022-11-15";
-  rev = "494eb71e5adfca31ec65dd535fce73de3c7c2efa";
-  hash = "sha256-ybJmHFAPMuqLs4gbr2VuJA1ET5eaSVfU9/Gfib7n/PM=";
+  version = "2022-12-19";
+  rev = "4849b548c1ffda841481c54e62fff249ed00b32c";
+  hash = "sha256-us8pQmJn16YwfVpE3CPVh9vqV0PxFI9MBhzko2AFg3M=";
 }; in
 stdenvNoCC.mkDerivation rec {
   # NOTE: this should be updated with linux_rpi
