From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] raspberrypifw-master: 2023-01-04 -> 2023-01-16
Date: Mon, 02 May 2022 19:56:57 +0000
Message-ID: <171308.patch.b86dd08f1169@nixpkgs.nixlore.dev>
In-Reply-To: <171308@nixpkgs.nixlore.dev>
References: <171308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171308/commits/b86dd08f116961bf96151402a1ed278292f58206
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firmware/raspberrypi/master.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/raspberrypi/master.nix b/pkgs/os-specific/linux/firmware/raspberrypi/master.nix
index e3d8386e196a..4e9ef58c9129 100644
--- a/pkgs/os-specific/linux/firmware/raspberrypi/master.nix
+++ b/pkgs/os-specific/linux/firmware/raspberrypi/master.nix
@@ -1,9 +1,9 @@
 { lib, stdenvNoCC, fetchFromGitHub }:
 
 let verinfo = {
-  version = "2023-01-04";
-  rev = "03e04372dea46d38e42d3208a11f8ee37bff09bf";
-  hash = "sha256-jt4CJ5IZksJKPZF1wNhwLHlreGXJfeuuF29CRpx67gw=";
+  version = "2023-01-16";
+  rev = "76e9fa24526eb79428e236e165ea7a6d36ed0d2f";
+  hash = "sha256-HxUeHODp15TTko8uq69LF26/OYysgs0qbjMfVRAUqdU=";
 }; in
 stdenvNoCC.mkDerivation rec {
   # NOTE: this should be updated with linux_rpi
