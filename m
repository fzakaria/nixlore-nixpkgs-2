From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.combined.scheme-minimal: can't find the format file `pdflatex.fmt'
Date: Fri, 23 Oct 2020 00:43:36 +0000
Message-ID: <101405.c714838611@nixpkgs.nixlore.dev>
In-Reply-To: <101405@nixpkgs.nixlore.dev>
References: <101405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101405#issuecomment-714838611
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One would also need to figure out how to update fmtutil.cnf to disable the missing formats, so that texlinks is prevented from re-creating symlinks in bin/ for those.
