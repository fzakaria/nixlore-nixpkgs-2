From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE.md: change nixpkgs-review wip to PR
Date: Wed, 10 Nov 2021 17:38:54 +0000
Message-ID: <145387.rc746829129@nixpkgs.nixlore.dev>
In-Reply-To: <145387.rc746826145@nixpkgs.nixlore.dev>
References: <145387@nixpkgs.nixlore.dev> <145387.rc746826145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145387#discussion_r746829129
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -26,7 +26,7 @@ Reviewing guidelines: https://nixos.org/manual/nixpkgs/unstable/#chap-reviewing-
>    - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
>    - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
>    - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
> -- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
> +- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review pr PRNUMBER"`. see [usage](https://github.com/Mic92/nixpkgs-review#usage)

I would also prefer having `rev HEAD` instead
