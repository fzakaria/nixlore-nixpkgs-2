From: =?utf-8?q?Florian_B=C3=BCstgens?= <fb@fx-ttr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Removing maintainer list from package
Date: Sun, 08 Jan 2023 09:26:31 +0000
Message-ID: <209652.patch.7af23082bb1c@nixpkgs.nixlore.dev>
In-Reply-To: <209652@nixpkgs.nixlore.dev>
References: <209652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209652/commits/7af23082bb1cfd216217395e59f0572ac0e7e037
X-GitHub-Login: fmarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/lsp-bridge/default.nix  | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
index 7bfd9798b0b2..549d81b875e8 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
@@ -75,6 +75,5 @@ in trivialBuild {
         Lsp-bridge will provide smooth completion experience without compromise to slow down emacs' performance.
       '';
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ fxttr ];
   };
 }
