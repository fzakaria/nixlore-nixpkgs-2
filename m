From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.numba: unstable-2023-08-02 -> unstable-2023-08-11
Date: Sat, 12 Aug 2023 16:12:38 +0000
Message-ID: <248370.c1675983107@nixpkgs.nixlore.dev>
In-Reply-To: <248370@nixpkgs.nixlore.dev>
References: <248370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248370#issuecomment-1675983107
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Must be. Updated to latest commit from upstream while I was at it.
> 
> 
> 
> Would it be possible to verify this please? I'm just deeply interested whether this is something funny about GitHub's `git archive` calls. You can check that by going back to the old hash. Use `diff --recursive` between that `nix build -Lf. python3.pkgs.numba.src` result and the manually downloaded and extracted tarball. The old hash, according to ofborg it was:
> 
> 
> 
> ```
> 
> error: hash mismatch in fixed-output derivation '/nix/store/gmbmcx9w50spng382divw5ajckbpgwc7-source.drv':
> 
>          specified: sha256-38VpO2wI7IDYm96FH+93xVJeN1HA/lD66RO4svxkgUg=
> 
>             got:    sha256-oJZL0JXcmGhCm6EhGW+f3PQ86jz3g8OMIO3pnH5wQxY=
> 
> ```
> 
> 
> 
> See previous build attempts [here](https://logs.ofborg.org/?key=nixos%2Fnixpkgs.248370).

I saw the same hash locally when I did a build of the previous commit after the rebase with that new logic. I just updated to latest commit since this wasn't merged yet. I won't be able to dive deep into it for a bit since im packing for vacation.
