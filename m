From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] emacsPackages.magit-delta: add git as a build-time dependency
Date: Sat, 03 Oct 2020 15:29:26 +0000
Message-ID: <99485.patch.8534707a7dac@nixpkgs.nixlore.dev>
In-Reply-To: <99485@nixpkgs.nixlore.dev>
References: <99485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99485/commits/8534707a7dac44a1e2def27f4d2b14fef47442c8
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs-modes/melpa-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
index 200f471ac9fe..305d60aa305a 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
@@ -269,6 +269,8 @@ let
 
         magit-circleci = buildWithGit super.magit-circleci;
 
+        magit-delta = buildWithGit super.magit-delta;
+
         orgit = buildWithGit super.orgit;
 
         orgit-forge = buildWithGit super.orgit-forge;
