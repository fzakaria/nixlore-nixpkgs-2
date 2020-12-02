From: "Nathan van Doorn" <nvd1234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] haskellPackages.arithmoi: mark as not broken
Date: Wed, 02 Dec 2020 12:12:04 +0000
Message-ID: <105690.patch.81a73f28d1b8@nixpkgs.nixlore.dev>
In-Reply-To: <105690@nixpkgs.nixlore.dev>
References: <105690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105690/commits/81a73f28d1b88f321d45228b88c4ddd1aa2fae4d
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 4f755b2c5470..388c667778e8 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -3194,7 +3194,6 @@ broken-packages:
   - arion
   - arith-encode
   - arithmetic-circuits
-  - arithmoi
   - armada
   - armor
   - arpa
