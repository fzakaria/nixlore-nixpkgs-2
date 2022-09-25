From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.combined.scheme-basic: ordering nondeterminism
Date: Sun, 25 Sep 2022 09:53:47 +0000
Message-ID: <192736.c1257158437@nixpkgs.nixlore.dev>
In-Reply-To: <192736@nixpkgs.nixlore.dev>
References: <192736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192736#issuecomment-1257158437
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is an issue with [`fmtutil`](https://github.com/TeX-Live/texlive-source/blob/ee52d1cdef61c4a97029a79588526b0a8553b257/texk/texlive/linked_scripts/texlive/fmtutil.pl#L683), respectively the tools called by `fmtutil`, so it should be solved upstream.
