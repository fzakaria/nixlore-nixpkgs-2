From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.profiteur: remove unnecessary parens
Date: Tue, 05 Jan 2021 04:05:32 +0000
Message-ID: <108452.patch.8ff0049baf84@nixpkgs.nixlore.dev>
In-Reply-To: <108452@nixpkgs.nixlore.dev>
References: <108452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108452/commits/8ff0049baf8402b512f113c9d76e08123c343fde
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 72f8654a57e7..ce48c3578039 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1554,6 +1554,6 @@ self: super: {
 
   # overly strict dependency on aeson
   # https://github.com/jaspervdj/profiteur/issues/33
-  profiteur = doJailbreak (super.profiteur);
+  profiteur = doJailbreak super.profiteur;
 
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
