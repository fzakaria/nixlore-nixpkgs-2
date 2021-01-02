From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/32] haskellPackages.arbtt: unbreak
Date: Sat, 02 Jan 2021 19:22:39 +0000
Message-ID: <108252.patch.a9acf8eba560@nixpkgs.nixlore.dev>
In-Reply-To: <108252@nixpkgs.nixlore.dev>
References: <108252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108252/commits/a9acf8eba5601e2a4f8cd3a7fb14829ce127674c
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to https://github.com/nomeata/arbtt/issues/43 `arbtt` now
builds successfully :tada:
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index cf9d977b26dc..0e23e42128b1 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -3200,7 +3200,6 @@ broken-packages:
   - arbor-monad-counter
   - arbor-monad-metric
   - arbor-monad-metric-datadog
-  - arbtt
   - arch-hs
   - archive-libarchive
   - archiver
