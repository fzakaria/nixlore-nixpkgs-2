From: "Aidan Gauland" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] header-file-mode: fix build
Date: Tue, 19 Apr 2022 04:39:44 +0000
Message-ID: <169276.patch.d71cc5bbadc0@nixpkgs.nixlore.dev>
In-Reply-To: <169276@nixpkgs.nixlore.dev>
References: <169276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169276/commits/d71cc5bbadc09e344950e65763e1eb2ed55df1c1
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing qualifier for «maintainers».
---
 .../editors/emacs/elisp-packages/header-file-mode/default.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/header-file-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/header-file-mode/default.nix
index 7fd3280d807f..df001ea8ff73 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/header-file-mode/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/header-file-mode/default.nix
@@ -25,6 +25,6 @@ trivialBuild {
     '';
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
-    maintainers = with maintainers; [ aidalgol ];
+    maintainers = with lib.maintainers; [ aidalgol ];
   };
 }
