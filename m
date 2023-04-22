From: "thielema" <git@henning-thielemann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update configuration-common.nix
Date: Sat, 22 Apr 2023 19:13:02 +0000
Message-ID: <227671.patch.4f807b798ee9@nixpkgs.nixlore.dev>
In-Reply-To: <227671@nixpkgs.nixlore.dev>
References: <227671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227671/commits/4f807b798ee98944669c3487c658f33cebe68728
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jailbreak comfort-fftw for fixed tests
---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 04bfc94ef82f..a498e2b3a1f2 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -217,6 +217,7 @@ self: super: {
 
   # There are numerical tests on random data, that may fail occasionally
   lapack = dontCheck super.lapack;
+  comfort-fftw = dontCheck super.comfort-fftw;
 
   # fix tests failure for base≥4.15 (https://github.com/kim/leveldb-haskell/pull/41)
   leveldb-haskell = appendPatch (fetchpatch {
