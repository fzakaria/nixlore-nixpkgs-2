From: =?utf-8?q?Florian_B=C3=BCstgens?= <fb@fx-ttr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Updating meta description in lsp-bridge
Date: Sun, 08 Jan 2023 09:26:32 +0000
Message-ID: <209652.patch.da2d88564e3a@nixpkgs.nixlore.dev>
In-Reply-To: <209652@nixpkgs.nixlore.dev>
References: <209652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209652/commits/da2d88564e3a99d20a30604066ed72968b6f6a9f
X-GitHub-Login: fmarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/lsp-bridge/default.nix    | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
index 549d81b875e8..827bbbb0f0fe 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
@@ -69,10 +69,9 @@ in trivialBuild {
          '';
   
   meta = {
-    description = "Lsp-bridge's goal is to become the fastest LSP client in Emacs.";
+    description = "Fastest LSP client in Emacs.";
     longDescription = ''
-        Lsp-bridge uses python's threading technology to build caches that bridge Emacs and LSP server.
-        Lsp-bridge will provide smooth completion experience without compromise to slow down emacs' performance.
+        Using python's threading technology to build caches that bridge Emacs and LSP server.
       '';
     license = lib.licenses.gpl3;
   };
