From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collision between texlive and asymptote (#29671 back from the dead?)
Date: Thu, 17 Aug 2023 10:58:19 +0000
Message-ID: <249467.c1682073065@nixpkgs.nixlore.dev>
In-Reply-To: <249467@nixpkgs.nixlore.dev>
References: <249467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249467#issuecomment-1682073065
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I think the TeXLive package does not provide the binary, which is why one needs to install `asymptote` too.

It does now, actually. The current texlive.combine installs wrapped binaries for `bin/asy` and `bin/xasy` (which point back to the asymptote package, so you more or less get the same result in the end).

Keeping asymptote and texlive.asymptote versions in sync, that's another matter! I'll keep that in mind.
