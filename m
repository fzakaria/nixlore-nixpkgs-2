From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] emacs.pkgs.isearch-prop: fix
Date: Fri, 17 Sep 2021 13:26:18 +0000
Message-ID: <138279.patch.b8ffae12a01a@nixpkgs.nixlore.dev>
In-Reply-To: <138279@nixpkgs.nixlore.dev>
References: <138279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138279/commits/b8ffae12a01a8e06fa51ae34b0b012526145acfc
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/isearch-prop/default.nix        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/isearch-prop/default.nix b/pkgs/applications/editors/emacs/elisp-packages/isearch-prop/default.nix
index 6b298cee4891..067d6f4481f2 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/isearch-prop/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/isearch-prop/default.nix
@@ -1,5 +1,6 @@
 { lib
 , stdenv
+, fetchFromGitHub
 , trivialBuild
 , emacs
 }:
