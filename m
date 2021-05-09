From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] bzip2_1_1: don't manually enableParallelBuilding
Date: Sun, 09 May 2021 21:13:09 +0000
Message-ID: <122390.patch.0e81f1a1bdb6@nixpkgs.nixlore.dev>
In-Reply-To: <122390@nixpkgs.nixlore.dev>
References: <122390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122390/commits/0e81f1a1bdb6177f57a3c3366e9f37531efd28b0
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is automatic for Meson builds.
---
 pkgs/tools/compression/bzip2/1_1.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/compression/bzip2/1_1.nix b/pkgs/tools/compression/bzip2/1_1.nix
index 7557c5843ccc..ca5670a2e512 100644
--- a/pkgs/tools/compression/bzip2/1_1.nix
+++ b/pkgs/tools/compression/bzip2/1_1.nix
@@ -34,8 +34,6 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
-  enableParallelBuilding = true;
-
   meta = with lib; {
     description = "High-quality data compression program";
     license = licenses.bsdOriginal;
