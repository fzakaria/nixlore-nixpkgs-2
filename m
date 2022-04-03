From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/39] r3rs: remove after being marked broken for over two years
Date: Sun, 03 Apr 2022 11:47:18 +0000
Message-ID: <167027.patch.2be6396776a4@nixpkgs.nixlore.dev>
In-Reply-To: <167027@nixpkgs.nixlore.dev>
References: <167027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167027/commits/2be6396776a444126796ed8acb6c1c3b2d3e9f51
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was marked in commit d7f3e5a8f0bddc8eaf9e0cffd9183bd28f71e26b by Robin Gloster on 2017-03-29 (commited on 2017-03-30)
---
 pkgs/data/documentation/rnrs/r3rs.nix | 7 -------
 pkgs/top-level/all-packages.nix       | 2 --
 2 files changed, 9 deletions(-)
 delete mode 100644 pkgs/data/documentation/rnrs/r3rs.nix

diff --git a/pkgs/data/documentation/rnrs/r3rs.nix b/pkgs/data/documentation/rnrs/r3rs.nix
deleted file mode 100644
index d252a1680bd7..000000000000
--- a/pkgs/data/documentation/rnrs/r3rs.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ fetchurl, stdenv, texinfo }:
-
-import ./common.nix {
-  inherit fetchurl stdenv texinfo;
-  revision = 3;
-  sha256 = "0knrpkr74s8yn4xcqxkqpgxmzdmzrvahh1n1csqc1wwd2rb4vnpr";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb8871ecc51e..f3f735bb86f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24386,8 +24386,6 @@ with pkgs;
 
   quattrocento-sans = callPackage ../data/fonts/quattrocento-sans {};
 
-  r3rs = callPackage ../data/documentation/rnrs/r3rs.nix { };
-
   r4rs = callPackage ../data/documentation/rnrs/r4rs.nix { };
 
   r5rs = callPackage ../data/documentation/rnrs/r5rs.nix { };
