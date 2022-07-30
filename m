From: "CompEng0001" <40290417+CompEng0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] fixed missing ';' on lines 52 and 55.
Date: Sat, 30 Jul 2022 15:38:36 +0000
Message-ID: <183988.patch.be8886636974@nixpkgs.nixlore.dev>
In-Reply-To: <183988@nixpkgs.nixlore.dev>
References: <183988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183988/commits/be888663697407a8926da129a4d091913a81c00b
X-GitHub-Login: CompEng0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index e60b5e8b42c9..bf00c0719f1d 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -49,10 +49,10 @@ let
 
       _2gua.rainbow-brackets = buildVscodeMarketplaceExtension {
         mktplcRef = {
-          publisher = "2gua"
+          publisher = "2gua";
           name = "Rainbow Brackets";
           version = "0.0.6";
-          sha256 = "3svGVbaxUh/60NywMdWFsL3fSv+kPgt39bGmPVIu6sI="
+          sha256 = "3svGVbaxUh/60NywMdWFsL3fSv+kPgt39bGmPVIu6sI=";
         };
         meta = {
           description = "Provide rainbow colors for the round brackets, the square brackets and the squiggly brackets. This is particularly useful for Lisp or Clojure programmers, and of course, JavaScript, and other programmer";
