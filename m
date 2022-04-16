From: "Shivam Kakkar" <shivam543@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linux_rpi: 5.10.92-1.20220118 -> 5.10.103-1.20220308
Date: Sat, 16 Apr 2022 11:21:52 +0000
Message-ID: <168905.patch.dd028ae0cbf8@nixpkgs.nixlore.dev>
In-Reply-To: <168905@nixpkgs.nixlore.dev>
References: <168905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168905/commits/dd028ae0cbf89720d030c25398490d2219ae68f0
X-GitHub-Login: shivamkakkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-rpi.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-rpi.nix b/pkgs/os-specific/linux/kernel/linux-rpi.nix
index 99b966ac5cde..60f9e4c6317f 100644
--- a/pkgs/os-specific/linux/kernel/linux-rpi.nix
+++ b/pkgs/os-specific/linux/kernel/linux-rpi.nix
@@ -2,9 +2,9 @@
 
 let
   # NOTE: raspberrypifw & raspberryPiWirelessFirmware should be updated with this
-  modDirVersion = "5.10.92";
-  tag = "1.20220118";
-  rev = "650082a559a570d6c9d2739ecc62843d6f951059";
+  modDirVersion = "5.10.103";
+  tag = "1.20220308";
+  rev = "dc6771425e9604650d1d57f7c69948be405f59a5";
 in
 lib.overrideDerivation (buildLinux (args // {
   version = "${modDirVersion}-${tag}";
@@ -14,7 +14,7 @@ lib.overrideDerivation (buildLinux (args // {
     owner = "raspberrypi";
     repo = "linux";
     inherit rev;
-    sha256 = "sha256-OSDx9dzqm8JnLUvdiv1aKqhRz80uWqfjXLd7m6ycXME=";
+    sha256 = "sha256-JFW65iRn/mtVjIh+iVz4/rg5aQhE4J+0M9KGsDPHWJg=";
   };
 
   defconfig = {
