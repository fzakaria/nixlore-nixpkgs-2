From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mftrace
Date: Sun, 28 Mar 2021 11:26:41 +0000
Message-ID: <117876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117876
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
From the project website: "mftrace is a small Python program that lets you trace a TeX bitmap font into a PFA or PFB font (A PostScript Type1 Scalable Font) or TTF (TrueType) font."

I came across it while trying to compile the [Comprehensive LaTeX Symbol list](https://ctan.org/tex-archive/info/symbols/comprehensive). It doesn't seem to be used a lot, but it seems nice to have, and I have just packaged it for myself anyway.

Working packaging attempt [here](https://github.com/NixOS/nixpkgs/compare/master...xworld21:mftrace), just two notes:
- mftrace needs texlive at runtime only (it finds fonts via `kpsewhich` and uses metafont binaries), I have left it out so that it works with any installed texlive, but it's also broken if there is none, is that ok?
- I have not added a maintainer!

**Metadata**

* homepage URL: https://lilypond.org/mftrace/
* source URL: https://github.com/hanwen/mftrace
* licenses: gpl2-only, free
* platforms: unix, windows (judging from the source – I have not tested it)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117876
