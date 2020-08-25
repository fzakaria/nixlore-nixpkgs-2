From: "Dhruv Dang" <hi@dhruv.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] remove unnecessary imports in ghcjs-ng/8.6/dep-overrides.nix
Date: Tue, 25 Aug 2020 11:17:53 +0000
Message-ID: <96272.patch.a6ac08e37c43@nixpkgs.nixlore.dev>
In-Reply-To: <96272@nixpkgs.nixlore.dev>
References: <96272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96272/commits/a6ac08e37c439b4d1ab364189fa7d2fb267c71b1
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghcjs-ng/8.6/dep-overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ghcjs-ng/8.6/dep-overrides.nix b/pkgs/development/compilers/ghcjs-ng/8.6/dep-overrides.nix
index c2f2cb3b81a5..bbf8a579919f 100644
--- a/pkgs/development/compilers/ghcjs-ng/8.6/dep-overrides.nix
+++ b/pkgs/development/compilers/ghcjs-ng/8.6/dep-overrides.nix
@@ -1,4 +1,4 @@
-{ lib, haskellLib, fetchFromGitHub }:
+{ haskellLib }:
 
 let inherit (haskellLib) doJailbreak dontHaddock dontCheck;
 in self: super: {
