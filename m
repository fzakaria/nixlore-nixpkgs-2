From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] singularity-tools: rearrarnge the input parameters
Date: Tue, 04 Apr 2023 11:15:11 +0000
Message-ID: <224636.patch.1218d32b4469@nixpkgs.nixlore.dev>
In-Reply-To: <224636@nixpkgs.nixlore.dev>
References: <224636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224636/commits/1218d32b44692ea7267d0349a78b9012aa46a889
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/singularity-tools/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/singularity-tools/default.nix b/pkgs/build-support/singularity-tools/default.nix
index 9689e4124590..ee9268bc5b7a 100644
--- a/pkgs/build-support/singularity-tools/default.nix
+++ b/pkgs/build-support/singularity-tools/default.nix
@@ -1,16 +1,16 @@
-{ runCommand
-, lib
+{ lib
 , stdenv
-, storeDir ? builtins.storeDir
-, writeScript
-, singularity
-, writeReferencesToFile
-, bash
+, runCommand
 , vmTools
+, writeReferencesToFile
+, writeScript
+, e2fsprogs
 , gawk
 , util-linux
+, bash
 , runtimeShell
-, e2fsprogs
+, singularity
+, storeDir ? builtins.storeDir
 }:
 rec {
   shellScript = name: text:
