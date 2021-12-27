From: "sequencer" <sequencer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: latex: CJK font broken in Mac
Date: Mon, 27 Dec 2021 16:42:09 +0000
Message-ID: <152355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152355
X-GitHub-Login: sequencer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
CJK font is broken in Mac
### Steps To Reproduce
Steps to reproduce the behavior:
1. add `main.tex`
```
\documentclass{ctexbook}
\usepackage{CJKutf8}
\begin{document}
\title{例子}
\tableofcontents
\end{document}
```
2. run `xelatex main.tex`
3. log:
```console
❯ xelatex main.tex
This is XeTeX, Version 3.141592653-2.6-0.999993 (Web2C 2021/NixOS.org) (preloaded format=xelatex)
 restricted \write18 enabled.
entering extended mode
(./main.tex
LaTeX2e <2020-10-01> patch level 4
L3 programming layer <2021-02-18>
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/ctex/ctexbook.cls
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/ctex/config/ctexbackend.cfg)
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/l3kernel/expl3.sty
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/l3backend/l3backend-xetex.def (|extractbb --version)))
Document Class: ctexbook 2021/03/14 v2.5.6 Chinese adapter for class book (CTEX
)

(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/l3packages/xparse/xparse.sty
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/l3packages/xparse/xparse-2020-10-01.sty
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/l3packages/xparse/xparse-generic.tex)))
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/l3packages/l3keys2e/l3keys2e.sty)
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/ctex/ctexhook.sty)
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/ctex/ctexpatch.sty)
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/base/fix-cm.sty
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/base/ts1enc.def))
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/everysel/everysel.sty
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/everysel/everysel-2011-10-28.sty))
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/ctex/config/ctexopts.cfg)
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/base/book.cls
Document Class: book 2020/04/10 v1.4m Standard LaTeX document class

(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/base/bk10.cloFontconfig error: Cannot load default config file: No such file: (null)
))
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/ctex/engine/ctex-engine-xetex.def
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/xelatex/xecjk/xeCJK.sty
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/l3packages/xtemplate/xtemplate.sty)
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/fontspec/fontspec.sty
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/fontspec/fontspec-xetex.sty
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/base/fontenc.sty)
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/fontspec/fontspec.cfg)))
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/xelatex/xecjk/xeCJK.cfg)))
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/zhnumber/zhnumber.sty
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/zhnumber/zhnumber-utf8.cfg))
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/ctex/scheme/ctex-scheme-chinese-book.def
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/ctex/config/ctex-name-utf8.cfg))
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/ctex/ctex-c5size.clo)
(/nix/store/8d49pm6qsxawcg6q0nk9crwq7r8q7a4y-texlive-combined-full-2021.2021040
8/share/texmf/tex/latex/ctex/fontset/ctex-fontset-macnew.def

! Package fontspec Error: The font "Songti SC Light" cannot be found.
```
### Expected behavior
be able to compile

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.3.0, macOS 12.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.16`
 - channels(user): `"nixpkgs-22.05pre340045.f01adc7b35a"`
 - channels(root): `"nixpkgs-21.11pre325327.30f73c6493b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152355
