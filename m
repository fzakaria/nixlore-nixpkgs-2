From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] haskellPackages.fakedata-quickcheck: unbreak
Date: Tue, 09 Mar 2021 10:50:04 +0000
Message-ID: <115509.patch.ca79cf2b3661@nixpkgs.nixlore.dev>
In-Reply-To: <115509@nixpkgs.nixlore.dev>
References: <115509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115509/commits/ca79cf2b3661ed3ebe1ef20535e6ef708ba99183
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index cee6998ae035..26d9794e8443 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -5145,7 +5145,6 @@ broken-packages:
   - FailureT
   - fake
   - fake-type
-  - fakedata-quickcheck
   - faktory
   - falling-turnip
   - fallingblocks
