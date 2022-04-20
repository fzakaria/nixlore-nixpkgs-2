From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] naproche: add to release-haskell.nix
Date: Wed, 20 Apr 2022 06:03:48 +0000
Message-ID: <169400.patch.dca08f645d66@nixpkgs.nixlore.dev>
In-Reply-To: <169400@nixpkgs.nixlore.dev>
References: <169400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169400/commits/dca08f645d6632449f5a5a1e329296a87033503f
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will ensure maintainers get notified on haskell updates
---
 pkgs/top-level/release-haskell.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 4eb8d040a7da..0937a86a22cf 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -195,6 +195,7 @@ let
         madlang
         matterhorn
         mueval
+        naproche
         neuron-notes
         niv
         nix-delegate
