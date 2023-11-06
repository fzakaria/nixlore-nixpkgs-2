From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtickit: refactor derivation
Date: Mon, 06 Nov 2023 23:11:31 +0000
Message-ID: <259479.c1797009516@nixpkgs.nixlore.dev>
In-Reply-To: <259479@nixpkgs.nixlore.dev>
References: <259479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259479#issuecomment-1797009516
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 259479` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 2 packages built:
> 
>     * a4
> 
>     * libtickit
> 
> 
>     * [x]  `nix-update -u libtickit` works
> 
>     * [x]  package name fits guidelines
> 
>     * [x]  package version fits guidelines
> 
>     * [x]  package build on x86_64-linux
> 
>     * [x]  executables tested on x86_64-linux
> 
>     * [x]  all depending packages build
> 
>     * [ ]  patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
> 
> 
> The last point is a nit, but since this is a refactor PR i consider it within scope. Please also document _why_ the test is disabled.

Added a comment to the patch. `ofborg`'s evaluation would always fail on MacOS if test 18 was enabled.
