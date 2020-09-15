From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hledger: 1.19 -> 1.19.1
Date: Tue, 15 Sep 2020 01:43:39 +0000
Message-ID: <98019.patch.5d77421642aa@nixpkgs.nixlore.dev>
In-Reply-To: <98019@nixpkgs.nixlore.dev>
References: <98019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98019/commits/5d77421642aa16ba6f114e7275a2c48c3a91d5f4
X-GitHub-Login: charukiewicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix.yaml         | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index c62e3a160e80..adfa0106921a 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -72,6 +72,13 @@ default-package-overrides:
   # gi-gdkx11-4.x requires gtk-4.x, which is still under development and
   # not yet available in Nixpkgs
   - gi-gdkx11 < 4
+  # This bumps hledger from 1.19 to 1.19.1.  There is a small bug in 1.19 that
+  # is fixed in 1.19.1.
+  # https://github.com/simonmichael/hledger/issues/1349
+  - hledger ==1.19.1
+  - hledger-lib ==1.19.1
+  - hledger-ui ==1.19.1
+  - hledger-web ==1.19.1
   # LTS Haskell 16.12
   - abstract-deque ==0.3
   - abstract-par ==0.3.3
