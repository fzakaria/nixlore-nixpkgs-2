From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/22] haskellPackages.orgstat: unmark as broken
Date: Fri, 23 Apr 2021 19:18:16 +0000
Message-ID: <120446.patch.25238f1ee542@nixpkgs.nixlore.dev>
In-Reply-To: <120446@nixpkgs.nixlore.dev>
References: <120446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120446/commits/25238f1ee5421a2dd30aad06d13642ff898df4ff
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream resolved the compilation issue with more recent base:
https://github.com/volhovm/orgstat/issues/15
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 1fd7b35497f5..a9a16f7ce43f 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -8744,7 +8744,6 @@ broken-packages:
   - org-mode-lucid
   - organize-imports
   - orgmode
-  - orgstat
   - origami
   - orizentic
   - OrPatterns
