From: "Michael Lohmann" <michael.lohmann@bevuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/manual/manpages: add description on previewing manpage files
Date: Sun, 05 Feb 2023 22:57:19 +0000
Message-ID: <214833.patch.d0653b5899f1@nixpkgs.nixlore.dev>
In-Reply-To: <214833@nixpkgs.nixlore.dev>
References: <214833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214833/commits/d0653b5899f1c2068d9692725bf0d0ce80463d10
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was a bit lost with the new manpage format and it took me some time to
find the corresponding pull request by @pennae with a very helpful
comment of @alyssais that mentioned this:
https://github.com/NixOS/nixpkgs/pull/213256#issuecomment-1407713215
---
 nixos/doc/manual/manpages/README.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/manpages/README.md b/nixos/doc/manual/manpages/README.md
index ed2682e5332d..fa5fc09a4fc7 100644
--- a/nixos/doc/manual/manpages/README.md
+++ b/nixos/doc/manual/manpages/README.md
@@ -4,6 +4,8 @@ This is the collection of NixOS manpages, excluding `configuration.nix(5)`.
 
 Man pages are written in [`mdoc(7)` format](https://mandoc.bsd.lv/man/mdoc.7.html) and should be portable between mandoc and groff for rendering (though minor differences may occur, mandoc and groff seem to have slightly different spacing rules.)
 
+For previewing edited files, you can just run `man path/to/file.8` and you will see it rendered.
+
 Being written in `mdoc` these manpages use semantic markup. This file provides a guideline on where to apply which of the semantic elements of `mdoc`.
 
 ### Command lines and arguments
