From: "Nathan van Doorn" <nvd1234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] haskellPackages.cantor-pairing: mark as not broken
Date: Wed, 02 Dec 2020 12:12:07 +0000
Message-ID: <105690.patch.5017fab7970f@nixpkgs.nixlore.dev>
In-Reply-To: <105690@nixpkgs.nixlore.dev>
References: <105690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105690/commits/5017fab7970fa29ed31bb4917f8f83328d19f7d5
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 4f42510ccba9..153254369045 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -3789,7 +3789,6 @@ broken-packages:
   - canteven-log
   - canteven-parsedate
   - cantor
-  - cantor-pairing
   - cao
   - cap
   - Capabilities
