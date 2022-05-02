From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] raspberrypifw-master: 2022-12-19 -> 2023-01-04
Date: Mon, 02 May 2022 19:56:53 +0000
Message-ID: <171308.patch.3827dcefac7f@nixpkgs.nixlore.dev>
In-Reply-To: <171308@nixpkgs.nixlore.dev>
References: <171308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171308/commits/3827dcefac7fbb1dc793f60b943f3d4147375bdd
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firmware/raspberrypi/master.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/raspberrypi/master.nix b/pkgs/os-specific/linux/firmware/raspberrypi/master.nix
index 369c1a75e84f..e3d8386e196a 100644
--- a/pkgs/os-specific/linux/firmware/raspberrypi/master.nix
+++ b/pkgs/os-specific/linux/firmware/raspberrypi/master.nix
@@ -1,9 +1,9 @@
 { lib, stdenvNoCC, fetchFromGitHub }:
 
 let verinfo = {
-  version = "2022-12-19";
-  rev = "4849b548c1ffda841481c54e62fff249ed00b32c";
-  hash = "sha256-us8pQmJn16YwfVpE3CPVh9vqV0PxFI9MBhzko2AFg3M=";
+  version = "2023-01-04";
+  rev = "03e04372dea46d38e42d3208a11f8ee37bff09bf";
+  hash = "sha256-jt4CJ5IZksJKPZF1wNhwLHlreGXJfeuuF29CRpx67gw=";
 }; in
 stdenvNoCC.mkDerivation rec {
   # NOTE: this should be updated with linux_rpi
