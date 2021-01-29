From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hoogle: add type
Date: Fri, 29 Jan 2021 12:04:09 +0000
Message-ID: <111154.patch.3f41fbc8e870@nixpkgs.nixlore.dev>
In-Reply-To: <111154@nixpkgs.nixlore.dev>
References: <111154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111154/commits/3f41fbc8e870a642e2dc5092554fc0421d0f4a8c
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/hoogle.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/development/hoogle.nix b/nixos/modules/services/development/hoogle.nix
index 6d6c88b9b2aa..bd55483f46d8 100644
--- a/nixos/modules/services/development/hoogle.nix
+++ b/nixos/modules/services/development/hoogle.nix
@@ -41,6 +41,7 @@ in {
     haskellPackages = mkOption {
       description = "Which haskell package set to use.";
       default = pkgs.haskellPackages;
+      type = types.package;
       defaultText = "pkgs.haskellPackages";
     };
 
