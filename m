From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] emacsPackages.instapaper: mark broken
Date: Thu, 10 Dec 2020 22:20:16 +0000
Message-ID: <106607.patch.75bd46846865@nixpkgs.nixlore.dev>
In-Reply-To: <106607@nixpkgs.nixlore.dev>
References: <106607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106607/commits/75bd468468651f637c16e06386361473337cc6dd
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/melpa-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
index a3615e622bf9..b4210a3aa0e8 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
@@ -420,6 +420,9 @@ let
         # upstream issue: missing file header
         initsplit = markBroken super.initsplit;
 
+        # upstream issue: missing file header
+        instapaper = markBroken super.instapaper;
+
         # upstream issue: missing file header
         jsfmt = markBroken super.jsfmt;
 
