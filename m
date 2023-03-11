From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lualatex cannot find Fira Code
Date: Sat, 11 Mar 2023 21:46:36 +0000
Message-ID: <118891.c1465028986@nixpkgs.nixlore.dev>
In-Reply-To: <118891@nixpkgs.nixlore.dev>
References: <118891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118891#issuecomment-1465028986
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce the issue anymore.
```tex
\documentclass{article}
\usepackage{fontspec}\setmonofont{Fira Code}
\begin{document}
Let's test the “programming ligatres” \verb|hello <> === ok nein|.
\end{document}
```
builds fine now. Looking at luaotfloads changelog, I suspect that the issue is fixed since the 3.19 release (which is contained in texlive-2022).
