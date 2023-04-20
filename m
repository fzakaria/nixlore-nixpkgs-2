From: "Janus Troelsen" <ysangkok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/72] haskell.packages.ghc961.singleton-bool: Remove useless assert
Date: Thu, 20 Apr 2023 15:31:59 +0000
Message-ID: <227288.patch.3c108bd5d84c@nixpkgs.nixlore.dev>
In-Reply-To: <227288@nixpkgs.nixlore.dev>
References: <227288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227288/commits/3c108bd5d84ce59d4cb94996547e4034ccb11aa7
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index 426a545fab91..a80c10df756a 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -87,7 +87,7 @@ self: super: {
   tasty-hedgehog = doDistribute self.tasty-hedgehog_1_4_0_1;
 
   # v0.1.6 forbids base >= 4.18
-  singleton-bool = assert !(self ? singleton-bool_0_1_7) doDistribute super.singleton-bool_0_1_7;
+  singleton-bool = doDistribute super.singleton-bool_0_1_7;
 
   #
   # Too strict bounds without upstream fix
