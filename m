From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] houdini: improve packaging
Date: Fri, 03 Nov 2023 21:35:12 +0000
Message-ID: <256685.c1793131562@nixpkgs.nixlore.dev>
In-Reply-To: <256685@nixpkgs.nixlore.dev>
References: <256685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256685#issuecomment-1793131562
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Result of `nixpkgs-review pr 256685` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> > 1 package failed to build:
> > ```
> > * houdini
> > ```
> 
> can this be because the package uses `requireFile` ? the required installation file cannot be easily downlowded automatically unfortunately, you need to register an (free) account on sidefx.com to proceed to the download page
> 
> with required file added to nix store `nixpkgs-review pr 256685` works for me

It looks like it, the error it showed did not look like a, let's say, nixy problem.

Could you run `nixpkgs-review pr --post-result 256685` so that the result is posted to this PR?
