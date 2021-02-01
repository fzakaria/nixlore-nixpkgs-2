From: "Fritz Otlinghaus" <github@otlingha.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/hoogle: add type"
Date: Mon, 01 Feb 2021 16:39:17 +0000
Message-ID: <111585.patch.9b6afb66c7f6@nixpkgs.nixlore.dev>
In-Reply-To: <111585@nixpkgs.nixlore.dev>
References: <111585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111585/commits/9b6afb66c7f6e7266da2d3456a5260983be40a85
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/hoogle.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/development/hoogle.nix b/nixos/modules/services/development/hoogle.nix
index bd55483f46d8..6d6c88b9b2aa 100644
--- a/nixos/modules/services/development/hoogle.nix
+++ b/nixos/modules/services/development/hoogle.nix
@@ -41,7 +41,6 @@ in {
     haskellPackages = mkOption {
       description = "Which haskell package set to use.";
       default = pkgs.haskellPackages;
-      type = types.package;
       defaultText = "pkgs.haskellPackages";
     };
 
