From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] session-management-for-emacs: fix lib attr missing
Date: Wed, 10 Nov 2021 04:29:53 +0000
Message-ID: <145306.patch.a4266d37289d@nixpkgs.nixlore.dev>
In-Reply-To: <145306@nixpkgs.nixlore.dev>
References: <145306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145306/commits/a4266d37289d0d769644b15ab071ec61584ba5fb
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/session-management-for-emacs/default.nix     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/session-management-for-emacs/default.nix b/pkgs/applications/editors/emacs/elisp-packages/session-management-for-emacs/default.nix
index 64a8402650b2..afc51e8fcc2a 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/session-management-for-emacs/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/session-management-for-emacs/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, emacs }:
+{ stdenv, fetchurl, emacs, lib }:
 
 stdenv.mkDerivation rec {
   pname = "session-management-for-emacs";
