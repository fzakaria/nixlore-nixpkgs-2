From: "Lukas Epple" <lukas.epple@possehl-analytics.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskell.packages.ghc924.dbus: adapt to 1.2.25 -> 1.2.26 update
Date: Fri, 02 Sep 2022 10:38:51 +0000
Message-ID: <189437.patch.8ab0b5d3d7e0@nixpkgs.nixlore.dev>
In-Reply-To: <189437@nixpkgs.nixlore.dev>
References: <189437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189437/commits/8ab0b5d3d7e045181b78592406da045bce397472
X-GitHub-Login: l-epple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
index 5fb3ae9f6c02..40d589a94be7 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
@@ -87,7 +87,7 @@ self: super: {
   constraints = doJailbreak super.constraints;
   cpphs = overrideCabal (drv: { postPatch = "sed -i -e 's,time >=1.5 && <1.11,time >=1.5 \\&\\& <1.12,' cpphs.cabal";}) super.cpphs;
   data-fix = doJailbreak super.data-fix;
-  dbus = self.dbus_1_2_25;
+  dbus = self.dbus_1_2_26;
   dec = doJailbreak super.dec;
   ed25519 = doJailbreak super.ed25519;
   ghc-byteorder = doJailbreak super.ghc-byteorder;
