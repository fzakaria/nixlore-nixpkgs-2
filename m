From: "Frederik Ramcke" <757280+EggBaconAndSpam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: 2.32-48 -> 2.32-54
Date: Mon, 23 Aug 2021 13:47:25 +0000
Message-ID: <135448.patch.3ecbe36e8d51@nixpkgs.nixlore.dev>
In-Reply-To: <135448@nixpkgs.nixlore.dev>
References: <135448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135448/commits/3ecbe36e8d5118f44994dcef6dcd2fd18c65eb02
X-GitHub-Login: EggBaconAndSpam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/glibc/2.32-master.patch.gz      | Bin 66850 -> 71829 bytes
 pkgs/development/libraries/glibc/common.nix   |   4 ++--
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.32-master.patch.gz b/pkgs/development/libraries/glibc/2.32-master.patch.gz
index 8ea998b5bea2cb66113573133190ff3a75fd51d6..b935f821e956ad3582d97f78bd5946b84cda5306 100644
GIT binary patch
delta 5190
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
MvYJSf+oCKC0NU;R$N&HU

delta 172
zcmbQbk!4XAOT!k%W|n&AkRMf5p36F?u^l^ktkZ4Fx<87doIC6o?|*Un&(#{W)b>~!
z4-;E+xLCoVydL$FTw7#SuUcdmPk7&O_D#hJMQ;V)Stm~aQV6eBxcYO+m5{axv%0+A
zGGuIUEOW2?^|RvF&SUKEY}VGlel+;BNUd9(u!Pw-a;=5vHEp%6eV0|&DfBtdVdN8L
fdF$?^qVr{LKG%_JRa`r=Y#AQzdpqgFEoKG)`ms-<

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 049688cf74d3..5d4556da32ed 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -42,7 +42,7 @@
 
 let
   version = "2.32";
-  patchSuffix = "-48";
+  patchSuffix = "-54";
   sha256 = "0di848ibffrnwq7g2dvgqrnn4xqhj3h96csn69q4da51ymafl9qn";
 in
 
@@ -61,7 +61,7 @@ stdenv.mkDerivation ({
     [
       /* No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git and using git would complicate bootstrapping.
           $ git fetch --all -p && git checkout origin/release/2.32/master && git describe
-          glibc-2.32-48-g16949aeaa0
+          glibc-2.32-54-g182ffd8e75
           $ git show --minimal --reverse glibc-2.32.. | gzip -9n --rsyncable - > 2.32-master.patch.gz
 
          To compare the archive contents zdiff can be used.
