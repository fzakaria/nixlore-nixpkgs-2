From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: fix texlive fonts for xetex
Date: Wed, 26 Apr 2023 14:56:58 +0000
Message-ID: <228196.c1523565458@nixpkgs.nixlore.dev>
In-Reply-To: <228196@nixpkgs.nixlore.dev>
References: <228196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228196#issuecomment-1523565458
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@apfelkuchen6

Logs
```
❯ ./result/bin/xelatex test.tex
This is XeTeX, Version 3.141592653-2.6-0.999994 (Web2C 2022/nixos.org) (preloaded format=xelatex)
 restricted \write18 enabled.
entering extended mode
(./test.tex
LaTeX2e <2022-11-01> patch level 1
L3 programming layer <2023-02-22>
(/nix/store/r4lg5xmjaa413a8wsi58mgwscz78fbih-texlive-combined-medium-2022.20221
227-texmfroot/texmf-dist/tex/latex/base/article.cls
Document Class: article 2022/07/02 v1.4n Standard LaTeX document class

(/nix/store/r4lg5xmjaa413a8wsi58mgwscz78fbih-texlive-combined-medium-2022.20221
227-texmfroot/texmf-dist/tex/latex/base/size10.clo))
(/nix/store/r4lg5xmjaa413a8wsi58mgwscz78fbih-texlive-combined-medium-2022.20221
227-texmfroot/texmf-dist/tex/latex/fontspec/fontspec.sty
(/nix/store/r4lg5xmjaa413a8wsi58mgwscz78fbih-texlive-combined-medium-2022.20221
227-texmfroot/texmf-dist/tex/latex/l3packages/xparse/xparse.sty
(/nix/store/r4lg5xmjaa413a8wsi58mgwscz78fbih-texlive-combined-medium-2022.20221
227-texmfroot/texmf-dist/tex/latex/l3kernel/expl3.sty
(/nix/store/r4lg5xmjaa413a8wsi58mgwscz78fbih-texlive-combined-medium-2022.20221
227-texmfroot/texmf-dist/tex/latex/l3backend/l3backend-xetex.def)))
(/nix/store/r4lg5xmjaa413a8wsi58mgwscz78fbih-texlive-combined-medium-2022.20221
227-texmfroot/texmf-dist/tex/latex/fontspec/fontspec-xetex.sty
(/nix/store/r4lg5xmjaa413a8wsi58mgwscz78fbih-texlive-combined-medium-2022.20221
227-texmfroot/texmf-dist/tex/latex/base/fontenc.sty)
(/nix/store/r4lg5xmjaa413a8wsi58mgwscz78fbih-texlive-combined-medium-2022.20221
227-texmfroot/texmf-dist/tex/latex/fontspec/fontspec.cfg)))
No file test.aux.

(/nix/store/r4lg5xmjaa413a8wsi58mgwscz78fbih-texlive-combined-medium-2022.20221
227-texmfroot/texmf-dist/tex/latex/base/ts1cmr.fd) [1] (./test.aux) )
Output written on test.pdf (1 page).
Transcript written on test.log.
```
The resulting PDF:
[test.pdf](https://github.com/NixOS/nixpkgs/files/11334304/test.pdf)
