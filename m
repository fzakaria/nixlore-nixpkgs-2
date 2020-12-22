From: "Pierre Allix" <pierre.allix.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix small typo in a comment of emacs-packages
Date: Tue, 22 Dec 2020 11:59:18 +0000
Message-ID: <107396.patch.05fe6112c99d@nixpkgs.nixlore.dev>
In-Reply-To: <107396@nixpkgs.nixlore.dev>
References: <107396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107396/commits/05fe6112c99d2b93b15dafc32bfc43993c6b8bc4
X-GitHub-Login: pallix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index d044ed800485..8075b7da4f5c 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -4,7 +4,7 @@
 #
 # Recommended: simply use `emacsWithPackages` with the packages you want.
 #
-# Alterative: use `emacs`, install everything to a system or user profile
+# Alternative: use `emacs`, install everything to a system or user profile
 # and then add this at the start your `init.el`:
 /*
   (require 'package)
