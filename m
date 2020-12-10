From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] emacsPackages.sql-presto: mark broken
Date: Thu, 10 Dec 2020 22:20:18 +0000
Message-ID: <106607.patch.609843b47837@nixpkgs.nixlore.dev>
In-Reply-To: <106607@nixpkgs.nixlore.dev>
References: <106607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106607/commits/609843b47837252ff51d6e4c24113c2da7f65695
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/melpa-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
index cc8ac4b81ab8..5a02c97b6d01 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
@@ -447,6 +447,9 @@ let
         # upstream issue: missing file header
         speech-tagger = markBroken super.speech-tagger;
 
+        # upstream issue: missing file header
+        sql-presto = markBroken super.sql-presto;
+
         # upstream issue: missing file header
         textmate = markBroken super.textmate;
 
