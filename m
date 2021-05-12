From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/58] haskellPackages: add cdepillabout as maintainer for password and termonad
Date: Wed, 12 May 2021 13:06:07 +0000
Message-ID: <122719.patch.5c455dace174@nixpkgs.nixlore.dev>
In-Reply-To: <122719@nixpkgs.nixlore.dev>
References: <122719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122719/commits/5c455dace174830a6f308ce5ececaa2368f28442
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml        | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 35b59cf2d6e7..02b3f6d67105 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -177,8 +177,11 @@ package-maintainers:
     - hercules-ci-cnix-expr
     - hercules-ci-cnix-store
   cdepillabout:
+    - password
+    - password-instances
     - pretty-simple
     - spago
+    - termonad
   terlar:
     - nix-diff
   maralorn:
