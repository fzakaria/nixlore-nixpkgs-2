From: "Magnus Therning" <magnus@therning.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Unbreak servant-docs
Date: Wed, 21 Apr 2021 06:43:40 +0000
Message-ID: <120026.patch.566661348edd@nixpkgs.nixlore.dev>
In-Reply-To: <120026@nixpkgs.nixlore.dev>
References: <120026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120026/commits/566661348edd048f62f91ae20161257f51268843
X-GitHub-Login: magthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index bceb79233afa..9485cc0cc3d3 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -10001,7 +10001,6 @@ broken-packages:
   - servant-db
   - servant-db-postgresql
   - servant-dhall
-  - servant-docs
   - servant-docs-simple
   - servant-ede
   - servant-ekg
