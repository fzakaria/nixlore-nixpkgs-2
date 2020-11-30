From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doc/builders/packages/xorg: Use ShellSession for shell.
Date: Mon, 30 Nov 2020 19:29:59 +0000
Message-ID: <105481.patch.874e3587eef7@nixpkgs.nixlore.dev>
In-Reply-To: <105481@nixpkgs.nixlore.dev>
References: <105481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105481/commits/874e3587eef756c7845d63cffe00a2f3662a8aee
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was worried, but the HTML output can still be copy-and-pasted, so it's
not a problem.
---
 doc/builders/packages/xorg.section.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/builders/packages/xorg.section.md b/doc/builders/packages/xorg.section.md
index 92df9e5464a3..be220a25404a 100644
--- a/doc/builders/packages/xorg.section.md
+++ b/doc/builders/packages/xorg.section.md
@@ -6,7 +6,7 @@ The Nix expressions for the X.org packages reside in `pkgs/servers/x11/xorg/defa
 
 X.org upstream releases used to include [katamari](https://en.wiktionary.org/wiki/%E3%81%8B%E3%81%9F%E3%81%BE%E3%82%8A) releases, which included a holistic recommended version for each tarball, up until 7.7. To create a list of tarballs in a katamari release:
 
-```sh
+```ShellSession
 export release="X11R7.7"
 export url="mirror://xorg/$release/src/everything/"
 cat $(PRINT_PATH=1 nix-prefetch-url $url | tail -n 1) \
@@ -22,7 +22,7 @@ The upstream release process for [X11R7.8](https://x.org/wiki/Releases/7.8/) doe
 
 The generator is invoked as follows:
 
-```sh
+```ShellSession
 cd pkgs/servers/x11/xorg
 <tarballs.list perl ./generate-expr-from-tarballs.pl
 ```
