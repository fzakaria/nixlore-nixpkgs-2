From: =?utf-8?q?Manuel_B=C3=A4renz?= <programming@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] agdaPackages.iowa-stdlib: Remove hydraPlatforms
Date: Thu, 22 Jul 2021 14:32:08 +0000
Message-ID: <131089.patch.9e31547a966d@nixpkgs.nixlore.dev>
In-Reply-To: <131089@nixpkgs.nixlore.dev>
References: <131089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131089/commits/9e31547a966da956c683cead7c8b57174b81cbb0
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are set automatically in the agda packages builder.
---
 pkgs/development/libraries/agda/iowa-stdlib/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/agda/iowa-stdlib/default.nix b/pkgs/development/libraries/agda/iowa-stdlib/default.nix
index ff92e6a0610b..1383cff9e55a 100644
--- a/pkgs/development/libraries/agda/iowa-stdlib/default.nix
+++ b/pkgs/development/libraries/agda/iowa-stdlib/default.nix
@@ -26,8 +26,6 @@ mkDerivation (rec {
     platforms = lib.platforms.unix;
     # broken since Agda 2.6.1
     broken = true;
-    # remove once unbroken
-    hydraPlatforms = lib.platforms.none;
     maintainers = with lib.maintainers; [ alexarice turion ];
   };
 })
