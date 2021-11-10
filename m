From: "Matthew Mazzanti" <matthew.mazzanti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix "session-management-for-emacs" license
Date: Wed, 10 Nov 2021 19:14:45 +0000
Message-ID: <145399.patch.b834903c0d9b@nixpkgs.nixlore.dev>
In-Reply-To: <145399@nixpkgs.nixlore.dev>
References: <145399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145399/commits/b834903c0d9b9d15bdc237dbec98e71b4dae239f
X-GitHub-Login: matthewmazzanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Change "license" to "licenses"
- Change to "gpl2", rather than non-existant "gpl" attr
---
 .../elisp-packages/session-management-for-emacs/default.nix     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/session-management-for-emacs/default.nix b/pkgs/applications/editors/emacs/elisp-packages/session-management-for-emacs/default.nix
index afc51e8fcc2a..71f9981f461a 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/session-management-for-emacs/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/session-management-for-emacs/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     */
     description = "Small session management for emacs";
     homepage = "http://emacs-session.sourceforge.net/";
-    license = license.gpl;
+    license = licenses.gpl2;
     maintainers = with maintainers; [ ];
   };
 }
