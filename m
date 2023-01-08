From: =?utf-8?q?Florian_B=C3=BCstgens?= <fb@fx-ttr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Removing trailing whitespaces in lsp-bridge/default.nix
Date: Sun, 08 Jan 2023 09:26:33 +0000
Message-ID: <209652.patch.7b1772779f00@nixpkgs.nixlore.dev>
In-Reply-To: <209652@nixpkgs.nixlore.dev>
References: <209652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209652/commits/7b1772779f008c50a08b27f180637c61440760af
X-GitHub-Login: fmarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/manual-packages/lsp-bridge/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
index 827bbbb0f0fe..59661e9c22f2 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lsp-bridge/default.nix
@@ -27,8 +27,8 @@ in trivialBuild {
   };
 
   patches = [ ./wrapper.patch ];
-  
-  packageRequires = 
+
+  packageRequires =
     [
       posframe
       markdown-mode
@@ -55,7 +55,7 @@ in trivialBuild {
     cp -r multiserver $out/share/emacs/site-lisp/
     cp -r resources $out/share/emacs/site-lisp/
     cp -r acm/icons $out/share/emacs/site-lisp/
- 
+
     runHook postInstall
   '';
 
@@ -67,7 +67,7 @@ in trivialBuild {
               --prefix PYTHONPATH : "${sexpdata}" \
               --prefix PYTHONPATH : "${six}";
          '';
-  
+
   meta = {
     description = "Fastest LSP client in Emacs.";
     longDescription = ''
