From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/36] hackage2nix: update the set of broken packages to fix evaluation
Date: Wed, 10 Jun 2020 08:55:54 +0000
Message-ID: <90032.patch.1cfe7187bb9e@nixpkgs.nixlore.dev>
In-Reply-To: <90032@nixpkgs.nixlore.dev>
References: <90032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90032/commits/1cfe7187bb9e90b2b445d34d33e2f205c13c1d5d
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-hackage2nix.yaml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 0f8b77235795..e2a183cf5b99 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -4922,6 +4922,7 @@ broken-packages:
   - fingertree-tf
   - finitary
   - finitary-derive
+  - finitary-optics
   - FiniteMap
   - firefly-example
   - first-and-last
@@ -8546,6 +8547,7 @@ broken-packages:
   - postgres-embedded
   - postgres-tmp
   - postgres-websockets
+  - postgresql-libpq-notify
   - postgresql-lo-stream
   - postgresql-named
   - postgresql-query
@@ -10223,7 +10225,6 @@ broken-packages:
   - tldr
   - tls-extra
   - tlynx
-  - tmp-postgres
   - tn
   - to-haskell
   - to-string-class
