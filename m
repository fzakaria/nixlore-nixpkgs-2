From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_18: fix eval
Date: Sun, 21 Aug 2022 03:33:07 +0000
Message-ID: <187678.patch.64d5ca085a8c@nixpkgs.nixlore.dev>
In-Reply-To: <187678@nixpkgs.nixlore.dev>
References: <187678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187678/commits/64d5ca085a8cfb55b9c9780642e79a4020ec717c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v18.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
index dd6028edcaa9..2bcf9aac950c 100644
--- a/pkgs/development/web/nodejs/v18.nix
+++ b/pkgs/development/web/nodejs/v18.nix
@@ -1,4 +1,4 @@
-{ callPackage, python3, fetchpatch, enableNpm ? true }:
+{ callPackage, python3, fetchpatch, enableNpm ? true, ... }:
 
 let
   buildNodejs = callPackage ./nodejs.nix {
