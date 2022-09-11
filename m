From: "Artur Cygan" <arczicygan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/22] haskellPackages.miso: unbreak
Date: Sun, 11 Sep 2022 03:58:03 +0000
Message-ID: <190744.patch.e68db864346d@nixpkgs.nixlore.dev>
In-Reply-To: <190744@nixpkgs.nixlore.dev>
References: <190744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190744/commits/e68db864346d9673f081ebe7b5968ef20bb7cbfa
X-GitHub-Login: expipiplus1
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
