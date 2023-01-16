From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE.md: Mention nix3 review command
Date: Mon, 16 Jan 2023 00:16:29 +0000
Message-ID: <210997.rc1070721266@nixpkgs.nixlore.dev>
In-Reply-To: <210997.rc1070711419@nixpkgs.nixlore.dev>
References: <210997@nixpkgs.nixlore.dev> <210997.rc1070711419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210997#discussion_r1070721266
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -20,7 +20,7 @@ For new packages please briefly describe the package or provide a link to its ho
>    - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
>    - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
>    - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
> -- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
> +- [ ] Tested compilation of all packages that depend on this change using `nix run nixpkgs#nixpkgs-review rev HEAD` or `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)

Maybe I misunderstand the intended target audience here, I don’t know. If I can recite the “experimental features nix-command flakes” incantation in my sleep but the only thing I remember about `nixpkgs-review` is “there was this whatchamacallit mentioned in the PR template”, *each time*, am I in it? Perhaps not, if that wasn’t the intention then I’m fine with seeing this closed and moving on.
