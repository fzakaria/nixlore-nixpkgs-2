From: "Nathan van Doorn" <nvd1234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] haskellPackages.arith-encode: mark as not broken
Date: Wed, 02 Dec 2020 12:12:05 +0000
Message-ID: <105690.patch.0ba8854f5c95@nixpkgs.nixlore.dev>
In-Reply-To: <105690@nixpkgs.nixlore.dev>
References: <105690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105690/commits/0ba8854f5c95c8b243ace4e91516b411b88abe97
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 388c667778e8..952b47a81ab4 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -3192,7 +3192,6 @@ broken-packages:
   - arguedit
   - ariadne
   - arion
-  - arith-encode
   - arithmetic-circuits
   - armada
   - armor
