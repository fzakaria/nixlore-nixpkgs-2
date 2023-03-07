From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elisp-packages/manual-packages.nix: use self-scoped callPackage
Date: Tue, 07 Mar 2023 13:02:36 +0000
Message-ID: <219982.patch.525aff3ab33a@nixpkgs.nixlore.dev>
In-Reply-To: <219982@nixpkgs.nixlore.dev>
References: <219982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219982/commits/525aff3ab33ab996d3532a45ec5478295c55a169
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/manual-packages.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index 3f6cd1e40c0a..a7e8721f75b8 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -2,7 +2,7 @@
 
 self:
 let
-  inherit (pkgs) callPackage;
+  inherit (self) callPackage;
 in
 {
   agda-input = callPackage ./manual-packages/agda-input { };
