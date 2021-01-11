From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/36] dhall-json: unmark as broken
Date: Mon, 11 Jan 2021 09:59:37 +0000
Message-ID: <109011.patch.aea756e9eb68@nixpkgs.nixlore.dev>
In-Reply-To: <109011@nixpkgs.nixlore.dev>
References: <109011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109011/commits/aea756e9eb68701df9ed27dcd9e5ec0d5e64a6e2
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 30d97c121696..54022dcb40ad 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -4598,7 +4598,6 @@ broken-packages:
   - dhall-check
   - dhall-docs
   - dhall-fly
-  - dhall-json
   - dhall-lsp-server
   - dhall-nix
   - dhall-nixpkgs
