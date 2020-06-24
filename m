From: "Siva Mahadevan" <me@svmhdvn.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hsimport: unbreak
Date: Wed, 24 Jun 2020 02:18:11 +0000
Message-ID: <91388.patch.2c69af8304b5@nixpkgs.nixlore.dev>
In-Reply-To: <91388@nixpkgs.nixlore.dev>
References: <91388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91388/commits/2c69af8304b52ee93d52dac9155b259f0c29ec84
X-GitHub-Login: svmhdvn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index cdb5795de4bb..b69a136dbea0 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -6372,7 +6372,6 @@ broken-packages:
   - hsI2C
   - hsignal
   - hSimpleDB
-  - hsimport
   - HsJudy
   - hskeleton
   - hslackbuilder
