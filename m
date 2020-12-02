From: "Nathan van Doorn" <nvd1234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] haskellPackages.enumeration: mark as not broken
Date: Wed, 02 Dec 2020 12:12:06 +0000
Message-ID: <105690.patch.0d43d10490e0@nixpkgs.nixlore.dev>
In-Reply-To: <105690@nixpkgs.nixlore.dev>
References: <105690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105690/commits/0d43d10490e06f0582bc04a954b640ec69b4f4af
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 952b47a81ab4..4f42510ccba9 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -4877,7 +4877,6 @@ broken-packages:
   - EnumContainers
   - enumerate
   - enumerate-function
-  - enumeration
   - enumerator
   - enumerator-fd
   - enumerator-tf
