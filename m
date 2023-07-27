From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scdoc: set `meta.mainProgram`
Date: Thu, 27 Jul 2023 03:12:17 +0000
Message-ID: <245649.patch.13ce1e45e123@nixpkgs.nixlore.dev>
In-Reply-To: <245649@nixpkgs.nixlore.dev>
References: <245649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245649/commits/13ce1e45e12313943c6cacbcf8ae49bf13266215
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to preventively follow https://github.com/NixOS/nixpkgs/pull/246386
---
 pkgs/tools/typesetting/scdoc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/typesetting/scdoc/default.nix b/pkgs/tools/typesetting/scdoc/default.nix
index f213b7817f2a..7ab2a82ed320 100644
--- a/pkgs/tools/typesetting/scdoc/default.nix
+++ b/pkgs/tools/typesetting/scdoc/default.nix
@@ -37,5 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ primeos AndersonTorres ];
     platforms = lib.platforms.unix;
+    mainProgram = "scdoc";
   };
 })
