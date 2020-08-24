From: "Dhruv Dang" <hi@dhruv.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] remove unnecessary imports in ghcjs-ng/8.6/dep-overrides.nix
Date: Mon, 24 Aug 2020 17:38:56 +0000
Message-ID: <96193.patch.a6ac08e37c43@nixpkgs.nixlore.dev>
In-Reply-To: <96193@nixpkgs.nixlore.dev>
References: <96193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96193/commits/a6ac08e37c439b4d1ab364189fa7d2fb267c71b1
X-GitHub-Login: dhruvio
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
