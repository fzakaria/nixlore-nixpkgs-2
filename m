From: "Poscat" <poscat@mail.poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haskellPackages: make poscat the maintainer for hinit
Date: Mon, 15 Feb 2021 12:50:06 +0000
Message-ID: <113199.patch.dbcf729604da@nixpkgs.nixlore.dev>
In-Reply-To: <113199@nixpkgs.nixlore.dev>
References: <113199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113199/commits/dbcf729604da885260339e2a54e5a7359f543fd9
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 4ad7837a9843..70a6d76df198 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2833,6 +2833,8 @@ package-maintainers:
     - gitit
     - yarn-lock
     - yarn2nix
+  poscat:
+    - hinit
 
 unsupported-platforms:
   alsa-mixer:                                   [ x86_64-darwin ]
