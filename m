From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] linux: 6.4.13 -> 6.4.14
Date: Sat, 02 Sep 2023 13:44:07 +0000
Message-ID: <252942.patch.4463e27333d0@nixpkgs.nixlore.dev>
In-Reply-To: <252942@nixpkgs.nixlore.dev>
References: <252942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252942/commits/4463e27333d01aa28180a4d4e1a5acb23ad04749
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f77a564a4465ff2b12f2f6adb86789ad198dff5f)
---
 pkgs/os-specific/linux/kernel/linux-6.4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-6.4.nix b/pkgs/os-specific/linux/kernel/linux-6.4.nix
index 40224f0052b3f..1cf9f26ba8aeb 100644
--- a/pkgs/os-specific/linux/kernel/linux-6.4.nix
+++ b/pkgs/os-specific/linux/kernel/linux-6.4.nix
@@ -3,7 +3,7 @@
 with lib;
 
 buildLinux (args // rec {
-  version = "6.4.13";
+  version = "6.4.14";
 
   # modDirVersion needs to be x.y.z, will automatically add .0 if needed
   modDirVersion = versions.pad 3 version;
@@ -13,6 +13,6 @@ buildLinux (args // rec {
 
   src = fetchurl {
     url = "mirror://kernel/linux/kernel/v6.x/linux-${version}.tar.xz";
-    sha256 = "1rf8bbgf1vam4m5sbmvb5ka9d8sy7jmnyx6pnn5kbzf91fsi2may";
+    sha256 = "1rjh0jrn5qvxwzmyg478n08vckkld8r52nkc102ppqvsfhiy7skm";
   };
 } // (args.argsOverride or { }))
