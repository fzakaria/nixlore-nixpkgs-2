From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Mon, 28 Feb 2022 07:39:43 +0000
Message-ID: <160733.c1053973113@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#issuecomment-1053973113
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Fixed `essence-of-live-coding-*` in a release just now, will tackle `rhine-*` ~tomorrow~ in the next days.
> 
> Seems like there are still some problems with `essence-of-*` after bumping: https://hydra.nixos.org/eval/1746091?filter=essence&compare=1746073&full=

Arrgh, those are packages that I accidentally uploaded to Hackage at some point. They're not libraries, and I'm not maintaining them on Hackage, only as code in the repo. Not sure what I should do. Deprecate it on Hackage? Start maintaining them on Hackage?
