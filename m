From: "Shivam Kakkar" <shivam543@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] raspberrypifw: 1.20220118 -> 1.20220308_buster
Date: Sat, 16 Apr 2022 11:21:51 +0000
Message-ID: <168905.patch.b00986d82408@nixpkgs.nixlore.dev>
In-Reply-To: <168905@nixpkgs.nixlore.dev>
References: <168905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168905/commits/b00986d82408add8eb42382c42984deb684dc337
X-GitHub-Login: shivamkakkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firmware/raspberrypi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/raspberrypi/default.nix b/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
index 7f0eef05dc4e..0eaf13cee19e 100644
--- a/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
+++ b/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
@@ -3,11 +3,11 @@
 stdenvNoCC.mkDerivation rec {
   # NOTE: this should be updated with linux_rpi
   pname = "raspberrypi-firmware";
-  version = "1.20220118";
+  version = "1.20220308_buster";
 
   src = fetchurl {
     url = "https://github.com/raspberrypi/firmware/archive/${version}.zip";
-    sha256 = "sha256-98rbwKIuB7vb4MWbFCr7TYsvJB0HzPdH8Tw0+bktK/M=";
+    sha256 = "sha256-G79D9uvVbsOLtzvfiGB3gXnNLzoPCJ2+07L6K+45QdA=";
   };
 
   nativeBuildInputs = [ unzip ];
