From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] emacs.pkgs.git-undo: fix
Date: Fri, 17 Sep 2021 13:26:17 +0000
Message-ID: <138279.patch.3342128e06b6@nixpkgs.nixlore.dev>
In-Reply-To: <138279@nixpkgs.nixlore.dev>
References: <138279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138279/commits/3342128e06b66534436444dfdef285815a2581de
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/git-undo/default.nix            | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/git-undo/default.nix b/pkgs/applications/editors/emacs/elisp-packages/git-undo/default.nix
index 7c45b11c840d..8b353409c372 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/git-undo/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/git-undo/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , fetchFromGitHub
 , emacs
+, trivialBuild
 }:
 
 trivialBuild {
