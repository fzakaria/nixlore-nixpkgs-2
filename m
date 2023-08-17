From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collision between texlive and asymptote (#29671 back from the dead?)
Date: Thu, 17 Aug 2023 11:31:54 +0000
Message-ID: <249467.c1682125537@nixpkgs.nixlore.dev>
In-Reply-To: <249467@nixpkgs.nixlore.dev>
References: <249467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249467#issuecomment-1682125537
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But if TeXLive way includes the fresh binary, maybe the answer here is that there is no reason to install both?

Yeah I don't think one needs to install both. Are there any other reasons for using `asymptote` instead of `texlive.asymptote`? Installing the docs via `pkgFilter` is tricky, but other than that, the texlive package seems to have everything, even the emacs package (in the wrong folder though).

Does that mean we can close the issue (possibly with a reminder to flag this in the release notes)?
