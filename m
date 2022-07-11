From: "Robert Vollmert" <rob@vllmrt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellPackages: unbreak hspec-wai-json
Date: Mon, 11 Jul 2022 13:51:07 +0000
Message-ID: <181110.patch.2c72e05260d1@nixpkgs.nixlore.dev>
In-Reply-To: <181110@nixpkgs.nixlore.dev>
References: <181110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181110/commits/2c72e05260d134d6497d6ace5121f252be0440dc
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/broken.yaml        | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index de79f8327914..7f9d2680fc6f 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -2456,7 +2456,6 @@ broken-packages:
   - hspec-snap
   - hspec-structured-formatter
   - hspec-tables
-  - hspec-wai-json
   - HsPerl5
   - hs-pgms
   - hspkcs11
