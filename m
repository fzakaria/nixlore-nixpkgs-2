From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RStudio's visual markdown editor stays loading forever
Date: Fri, 29 Sep 2023 15:24:08 +0000
Message-ID: <210826.c1741066291@nixpkgs.nixlore.dev>
In-Reply-To: <210826@nixpkgs.nixlore.dev>
References: <210826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210826#issuecomment-1741066291
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @kevinushey - thanks so much for your quick reply and for taking a look. This issue has been open awhile, and I should have included a link to the master branch. @Kupac just updated to [Rstudio 2023 09 0 463](https://github.com/NixOS/nixpkgs/pull/252047), and I think he addresses some of what you pointed out. @Kupac does your patch adjust for both of the Pandoc path constants? Latest patch from master: [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/rstudio/pandoc-nix-path.patch).

We might move this discussion to a branch soon to get some build logs going.
