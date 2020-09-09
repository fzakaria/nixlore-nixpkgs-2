From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hackage2nix: remove hsmagick
Date: Wed, 09 Sep 2020 19:16:42 +0000
Message-ID: <97588.patch.82ede050d7ed@nixpkgs.nixlore.dev>
In-Reply-To: <97588@nixpkgs.nixlore.dev>
References: <97588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97588/commits/82ede050d7ed671ea41d10a15cbec3875ac34dbb
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/82564
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index c62e3a160e80..74bb05152435 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -6499,7 +6499,6 @@ broken-packages:
   - hslogger-template
   - hslogstash
   - hsluv-haskell
-  - hsmagick
   - HSmarty
   - hsmodetweaks
   - Hsmtlib
