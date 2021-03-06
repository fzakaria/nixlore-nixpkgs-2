From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/42] haskellPackages.fakedata: unbreak
Date: Sat, 06 Mar 2021 14:36:46 +0000
Message-ID: <115256.patch.fb513ee96830@nixpkgs.nixlore.dev>
In-Reply-To: <115256@nixpkgs.nixlore.dev>
References: <115256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115256/commits/fb513ee96830b8ebe03f814048dcba9bb7a76af9
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 73794191f9d6..cee6998ae035 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -5145,7 +5145,6 @@ broken-packages:
   - FailureT
   - fake
   - fake-type
-  - fakedata
   - fakedata-quickcheck
   - faktory
   - falling-turnip
