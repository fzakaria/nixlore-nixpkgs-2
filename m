From: "Luke Clifton" <luke-clifton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] json-directory: mark unbroken
Date: Wed, 20 Jul 2022 13:37:54 +0000
Message-ID: <182207.patch.a88da924d7ec@nixpkgs.nixlore.dev>
In-Reply-To: <182207@nixpkgs.nixlore.dev>
References: <182207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182207/commits/a88da924d7ecda630dea2ed29c57bcc8d918f2e3
X-GitHub-Login: luke-clifton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of 1.0.2 this builds
---
 .../haskell-modules/configuration-hackage2nix/broken.yaml        | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 90dce7332b5f..f443d70c4a93 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -2778,7 +2778,6 @@ broken-packages:
   - json-ast-quickcheck
   - JSONb
   - json-builder
-  - json-directory
   - json-encoder
   - jsonextfilter
   - json-extra
