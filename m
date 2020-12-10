From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] emacsPackages.melancholy-theme: mark broken
Date: Thu, 10 Dec 2020 22:20:15 +0000
Message-ID: <106607.patch.183364f96f3f@nixpkgs.nixlore.dev>
In-Reply-To: <106607@nixpkgs.nixlore.dev>
References: <106607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106607/commits/183364f96f3f87f505f4c68f47b6eff4410fe343
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/melpa-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
index 041ca03cdb2e..a3615e622bf9 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
@@ -429,6 +429,9 @@ let
         # upstream issue: doesn't build
         magit-stgit = markBroken super.magit-stgit;
 
+        # upstream issue: missing file header
+        melancholy-theme = markBroken super.melancholy-theme;
+
         # upstream issue: doesn't build
         eterm-256color = markBroken super.eterm-256color;
 
