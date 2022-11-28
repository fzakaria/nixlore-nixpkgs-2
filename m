From: "Gabriella Gonzalez" <gabriella@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 88/90] s/for use for/for use with/
Date: Mon, 28 Nov 2022 19:50:15 +0000
Message-ID: <203499.patch.e6bab49e370b@nixpkgs.nixlore.dev>
In-Reply-To: <203499@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499/commits/e6bab49e370b7b6f3d41633d821bfb691d760c18
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

… based on feedback from @MaxGabriel
---
 pkgs/development/haskell-modules/lib/compose.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/lib/compose.nix b/pkgs/development/haskell-modules/lib/compose.nix
index 63de602d9faf..275aa0cb8b50 100644
--- a/pkgs/development/haskell-modules/lib/compose.nix
+++ b/pkgs/development/haskell-modules/lib/compose.nix
@@ -464,8 +464,8 @@ rec {
     allowInconsistentDependencies = true;
   });
 
-  # The motivation for this utility is for use for CI builds in order to avoid a
-  # full rebuild on every commit to the trunk development branch or every pull
+  # The motivation for this utility is for use with CI builds in order to avoid
+  # a full rebuild on every commit to the trunk development branch or every pull
   # request.  For more details, see:
   #
   # https://harry.garrood.me/blog/easy-incremental-haskell-ci-builds-with-ghc-9.4/
