From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] haskellPackages.servant-swagger: dont jailbreak
Date: Sun, 20 Nov 2022 08:35:06 +0000
Message-ID: <202022.patch.c249e29d973d@nixpkgs.nixlore.dev>
In-Reply-To: <202022@nixpkgs.nixlore.dev>
References: <202022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202022/commits/c249e29d973d4497a4b7a240c8e476fabd4fcae4
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
index 9f7e19b038de..94cca5270164 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
@@ -114,8 +114,6 @@ self: super: {
   resolv = doJailbreak super.resolv;
   retrie = dontCheck super.retrie;
   singleton-bool = doJailbreak super.singleton-bool;
-  servant = doJailbreak super.servant;
-  servant-swagger = doJailbreak super.servant-swagger;
 
   # Depends on utf8-light which isn't maintained / doesn't support base >= 4.16
   # https://github.com/haskell-infra/hackage-trustees/issues/347
