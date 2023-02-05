From: "Michael Lohmann" <mial.lohmann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ixos/manual/manpages: be more specific with filepath
Date: Sun, 05 Feb 2023 22:57:20 +0000
Message-ID: <214833.patch.ae88ec750c9c@nixpkgs.nixlore.dev>
In-Reply-To: <214833@nixpkgs.nixlore.dev>
References: <214833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214833/commits/ae88ec750c9cc3f15f6d384346c46d60058f99ca
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @pennae noted, the file path is only a fallback if it cannot be resolved in the man database

Co-authored-by: pennae <82953136+pennae@users.noreply.github.com>
---
 nixos/doc/manual/manpages/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/manpages/README.md b/nixos/doc/manual/manpages/README.md
index fa5fc09a4fc7..9923f4823922 100644
--- a/nixos/doc/manual/manpages/README.md
+++ b/nixos/doc/manual/manpages/README.md
@@ -4,7 +4,7 @@ This is the collection of NixOS manpages, excluding `configuration.nix(5)`.
 
 Man pages are written in [`mdoc(7)` format](https://mandoc.bsd.lv/man/mdoc.7.html) and should be portable between mandoc and groff for rendering (though minor differences may occur, mandoc and groff seem to have slightly different spacing rules.)
 
-For previewing edited files, you can just run `man path/to/file.8` and you will see it rendered.
+For previewing edited files, you can just run `man -l path/to/file.8` and you will see it rendered.
 
 Being written in `mdoc` these manpages use semantic markup. This file provides a guideline on where to apply which of the semantic elements of `mdoc`.
 
