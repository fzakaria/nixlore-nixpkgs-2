From: "Artur Cygan" <arczicygan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.miso: unbreak
Date: Thu, 15 Sep 2022 14:57:34 +0000
Message-ID: <191343.patch.e68db864346d@nixpkgs.nixlore.dev>
In-Reply-To: <191343@nixpkgs.nixlore.dev>
References: <191343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191343/commits/e68db864346d9673f081ebe7b5968ef20bb7cbfa
X-GitHub-Login: arcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/broken.yaml        | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index b2a861d53cea..7473fd261bff 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -3244,7 +3244,6 @@ broken-packages:
   - mios
   - MIP
   - mismi-s3-core
-  - miso
   - miso-examples
   - mit-3qvpPyAi6mH
   - mix-arrows
