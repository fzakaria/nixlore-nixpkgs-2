From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/36] hackage2nix: gcodehs and ttn-client can't be build because of broken dependencies
Date: Wed, 10 Jun 2020 08:55:57 +0000
Message-ID: <90032.patch.6efcae2c493f@nixpkgs.nixlore.dev>
In-Reply-To: <90032@nixpkgs.nixlore.dev>
References: <90032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90032/commits/6efcae2c493fd3e2b675582dfc878ab8b4933f96
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix.yaml          | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 6f66cdcc8c14..093a363a0800 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2677,11 +2677,11 @@ package-maintainers:
   sorki:
     - cayene-lpp
     - data-stm32
-    - gcodehs
+    # - gcodehs
     - nix-derivation
     - nix-narinfo
     - ttn
-    - ttn-client
+    # - ttn-client
     - zre
 
 unsupported-platforms:
@@ -5148,6 +5148,7 @@ broken-packages:
   - gas
   - gbu
   - gc-monitoring-wai
+  - gcodehs
   - gconf
   - gdax
   - gdiff-ig
@@ -10336,6 +10337,7 @@ broken-packages:
   - tsvsql
   - tsweb
   - ttask
+  - ttn-client
   - tttool
   - tubes
   - tuntap
