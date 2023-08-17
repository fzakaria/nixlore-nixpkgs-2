From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collision between texlive and asymptote (#29671 back from the dead?)
Date: Thu, 17 Aug 2023 19:36:23 +0000
Message-ID: <249467.c1682852202@nixpkgs.nixlore.dev>
In-Reply-To: <249467@nixpkgs.nixlore.dev>
References: <249467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249467#issuecomment-1682852202
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know of a convincing reason for a normal user to install asymptote separately

All right, so to conclude, @mikelygee could you please confirm that using `texlive.combine` only, without installing `asymptote` as well, works as you wish? The binaries for asymptote should already be included in `texlive.combine`. Please close the issue if that works ok.
