From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] haskellPackages.aeson-diff: remove unnecessary jailbreak
Date: Sun, 20 Nov 2022 08:34:52 +0000
Message-ID: <202022.patch.8e52ed5ec4c4@nixpkgs.nixlore.dev>
In-Reply-To: <202022@nixpkgs.nixlore.dev>
References: <202022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202022/commits/8e52ed5ec4c4165f0862e0ff90fa042f2b07c19e
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
index 61161568298d..08a87af20e4e 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
@@ -70,10 +70,6 @@ self: super: {
   extra = dontCheck super.extra;
 
   # Jailbreaks & Version Updates
-
-  # This `doJailbreak` can be removed once we have doctest v0.20
-  aeson-diff = assert super.doctest.version == "0.18.2"; doJailbreak super.aeson-diff;
-
   assoc = doJailbreak super.assoc;
   async = doJailbreak super.async;
   base64-bytestring = doJailbreak super.base64-bytestring;
