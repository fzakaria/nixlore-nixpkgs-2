From: "TredwellGit" <tredwell@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: 2.33-45 -> 2.33-47
Date: Sat, 17 Jul 2021 00:20:41 +0000
Message-ID: <130412.patch.80889eeae1fb@nixpkgs.nixlore.dev>
In-Reply-To: <130412@nixpkgs.nixlore.dev>
References: <130412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130412/commits/80889eeae1fbcf3dacab86a8eb1240508a7c76e6
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://sourceware.org/bugzilla/show_bug.cgi?id=28011
---
 .../libraries/glibc/2.33-master.patch.gz      | Bin 55158 -> 56984 bytes
 pkgs/development/libraries/glibc/common.nix   |   4 ++--
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.33-master.patch.gz b/pkgs/development/libraries/glibc/2.33-master.patch.gz
index 610f49d225928a4c7aa6c64cf234b74400f4fe0d..59230761cd432b3ae6e9a6bad5b7367b138426ab 100644
GIT binary patch
delta 1884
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
QcYQLS|CpyV&WM=-05YGh3jhEB

delta 44
zcmbQSm-*W|<_#g&l@4Eftx&D2)0M~~zID-xFsG>FU17T>RR&8ieEh9cvR|H=0RY-9
B6Q%$F

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 3a5da0afc744..e651a8effac9 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -42,7 +42,7 @@
 
 let
   version = "2.33";
-  patchSuffix = "-45";
+  patchSuffix = "-47";
   sha256 = "sha256-LiVWAA4QXb1X8Layoy/yzxc73k8Nhd/8z9i35RoGd/8=";
 in
 
@@ -61,7 +61,7 @@ stdenv.mkDerivation ({
     [
       /* No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git and using git would complicate bootstrapping.
           $ git fetch --all -p && git checkout origin/release/2.33/master && git describe
-          glibc-2.33-45-g58b90461ae
+          glibc-2.33-47-gb5711025bc
           $ git show --minimal --reverse glibc-2.33.. | gzip -9n --rsyncable - > 2.33-master.patch.gz
 
          To compare the archive contents zdiff can be used.
