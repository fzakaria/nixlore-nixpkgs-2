From: "Jappie Klooster" <jappieklooster@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.binary-search: unbreak
Date: Fri, 26 Feb 2021 23:33:31 +0000
Message-ID: <114518.patch.f6b58835d59d@nixpkgs.nixlore.dev>
In-Reply-To: <114518@nixpkgs.nixlore.dev>
References: <114518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114518/commits/f6b58835d59d16f433fb22556ede7efebfea0f78
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I maintain this as of version 2.0.0
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 05454bd0b892..d292adab45d4 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -3547,7 +3547,6 @@ broken-packages:
   - binary-indexed-tree
   - binary-protocol
   - binary-protocol-zmq
-  - binary-search
   - binary-streams
   - binary-tagged
   - binary-typed
