From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fix hoogle
Date: Tue, 27 Sep 2022 15:27:20 +0000
Message-ID: <193199.patch.fae52c738b5a@nixpkgs.nixlore.dev>
In-Reply-To: <193199@nixpkgs.nixlore.dev>
References: <193199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193199/commits/fae52c738b5a3d99b9a5906e8bb18c9197df31f8
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index 483a67cf9f65..1573adeca42e 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -84,6 +84,8 @@ in {
   foldl = doctest_0_20_broken super.foldl;
   prettyprinter-ansi-terminal = doctest_0_20_broken super.prettyprinter-ansi-terminal;
   pretty-simple = doctest_0_20_broken super.pretty-simple;
+  http-date = doctest_0_20_broken super.http-date;
+  network-byte-order = doctest_0_20_broken super.network-byte-order;
   co-log-core = doctest_0_20_broken (doJailbreak super.co-log-core);
 
   double-conversion = markBroken super.double-conversion;
