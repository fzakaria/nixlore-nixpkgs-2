From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dhall-lsp-server: unmark as broken
Date: Tue, 12 Jan 2021 17:09:11 +0000
Message-ID: <109126.patch.48db5825f5bd@nixpkgs.nixlore.dev>
In-Reply-To: <109126@nixpkgs.nixlore.dev>
References: <109126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109126/commits/48db5825f5bd3815537e727451ac3d0b81db6dba
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 54022dcb40ad..487944064ab5 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -4598,7 +4598,6 @@ broken-packages:
   - dhall-check
   - dhall-docs
   - dhall-fly
-  - dhall-lsp-server
   - dhall-nix
   - dhall-nixpkgs
   - dhall-text
