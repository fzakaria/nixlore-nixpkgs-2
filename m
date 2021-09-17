From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] emacs.pkgs.ess-R-object-popup: fix
Date: Fri, 17 Sep 2021 13:26:15 +0000
Message-ID: <138279.patch.5f03301dea3b@nixpkgs.nixlore.dev>
In-Reply-To: <138279@nixpkgs.nixlore.dev>
References: <138279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138279/commits/5f03301dea3b585f56f747512f72d18377099ef7
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/ess-R-object-popup/default.nix  | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/ess-R-object-popup/default.nix b/pkgs/applications/editors/emacs/elisp-packages/ess-R-object-popup/default.nix
index 9bbe7e4ca550..fa7725fbb94c 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/ess-R-object-popup/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/ess-R-object-popup/default.nix
@@ -1,6 +1,7 @@
 { lib
 , trivialBuild
 , fetchFromGitHub
+, emacs
 }:
 
 trivialBuild rec {
