From: "TredwellGit" <tredwell@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: 2.32-39 -> 2.32-40
Date: Sun, 28 Mar 2021 02:42:10 +0000
Message-ID: <117858.patch.6fb325e38947@nixpkgs.nixlore.dev>
In-Reply-To: <117858@nixpkgs.nixlore.dev>
References: <117858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117858/commits/6fb325e389475293e2b5b7378ce6434e8b61bf7d
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/glibc/2.32-master.patch.gz      | Bin 56968 -> 58063 bytes
 pkgs/development/libraries/glibc/common.nix   |  15 ++++++++-------
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.32-master.patch.gz b/pkgs/development/libraries/glibc/2.32-master.patch.gz
index bd99c36d741225496eaef384c4e7d2f339206569..bcf4d13443cf5e51b80d5f4cce4f65f8d4878585 100644
GIT binary patch
delta 4426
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

delta 3322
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
X=Jj*qZ4Fj8{xeA$8XHe^VrBpUB@krx

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index b3862cc5c0bc..7a83ffd36d74 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -42,7 +42,7 @@
 
 let
   version = "2.32";
-  patchSuffix = "-39";
+  patchSuffix = "-40";
   sha256 = "0di848ibffrnwq7g2dvgqrnn4xqhj3h96csn69q4da51ymafl9qn";
 in
 
@@ -59,12 +59,13 @@ stdenv.mkDerivation ({
 
   patches =
     [
-      /* No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git
-         and using git or something would complicate bootstrapping.
-         Fortunately it's not too big.
-          $ git checkout origin/release/2.32/master; git describe
-          glibc-2.32-39-g44b3959329
-          $ git show --reverse glibc-2.32.. | gzip -n -9 --rsyncable - > 2.32-master.patch.gz
+      /* No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git and using git would complicate bootstrapping.
+          $ git fetch --all -p && git checkout origin/release/2.32/master && git describe
+          glibc-2.32-40-g778b8d3786
+          $ git show --minimal --reverse glibc-2.32.. | gzip -9n --rsyncable - > 2.32-master.patch.gz
+
+         To compare the archive contents zdiff can be used.
+          $ zdiff -u 2.32-master.patch.gz ../nixpkgs/pkgs/development/libraries/glibc/2.32-master.patch.gz
        */
       ./2.32-master.patch.gz
 
