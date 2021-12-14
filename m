From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] emacsPackages.bqn-mode: update
Date: Tue, 14 Dec 2021 01:14:07 +0000
Message-ID: <150624.patch.62aacacb9828@nixpkgs.nixlore.dev>
In-Reply-To: <150624@nixpkgs.nixlore.dev>
References: <150624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150624/commits/62aacacb982889aeb7fe5da1904bbf2f04c057d8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it lives in a new repository.
---
 .../editors/emacs/elisp-packages/bqn-mode/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/bqn-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/bqn-mode/default.nix
index 591777831ed4..026136d21ea7 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/bqn-mode/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/bqn-mode/default.nix
@@ -5,7 +5,7 @@
 
 trivialBuild {
   pname = "bqn-mode";
-  version = "0.pre+unstable=2021-12-04";
+  version = "0.pre+date=2021-12-03";
 
   src = fetchFromGitHub {
     owner = "museoa";
