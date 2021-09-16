From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs.pkgs.agda-input: Fix syntax error
Date: Thu, 16 Sep 2021 22:48:38 +0000
Message-ID: <138199.patch.2a79244302be@nixpkgs.nixlore.dev>
In-Reply-To: <138199@nixpkgs.nixlore.dev>
References: <138199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138199/commits/2a79244302be9f4ad93ac51fe8aeff6df036c139
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/agda-input/default.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/agda-input/default.nix b/pkgs/applications/editors/emacs/elisp-packages/agda-input/default.nix
index e2a9944e83bf..a96f7393dfaf 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/agda-input/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/agda-input/default.nix
@@ -1,6 +1,6 @@
 { trivialBuild
 , haskellPackages
-}
+}:
 
 trivialBuild {
   pname = "agda-input";
