From: "Jappie Klooster" <jappieklooster@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.keter: unbreak
Date: Wed, 02 Mar 2022 13:42:57 +0000
Message-ID: <162486.patch.0e3fd23f2968@nixpkgs.nixlore.dev>
In-Reply-To: <162486@nixpkgs.nixlore.dev>
References: <162486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162486/commits/0e3fd23f2968c561fdf5b4a1771e55ab4f5a0326
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/broken.yaml        | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 88bcce49872f..450f3ab835b4 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -2735,7 +2735,6 @@ broken-packages:
   - kempe
   - kerry
   - Ketchup
-  - keter
   - keyed
   - keyring
   - khph
