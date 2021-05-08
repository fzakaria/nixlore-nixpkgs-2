From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pull request template: cleanup
Date: Sat, 08 May 2021 22:56:41 +0000
Message-ID: <117537.rc628806220@nixpkgs.nixlore.dev>
In-Reply-To: <117537.rc620813367@nixpkgs.nixlore.dev>
References: <117537@nixpkgs.nixlore.dev> <117537.rc620813367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117537#discussion_r628806220
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -23,6 +23,5 @@ Reviewing guidelines: https://nixos.org/manual/nixpkgs/unstable/#chap-reviewing-
>  - [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
>  - [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
>  - [ ] Tested execution of all binary files (usually in `./result/bin/`)
> -- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
> -- [ ] Ensured that relevant documentation is up to date
> +- [ ] Added a release notes entry if applicable

Do you know of such a place? The best idea I could find would be to replace with “Added a release notes entry if the change is major or breaking” based on various places in the nixpkgs manual; would that sound good to you? (I'm thinking that the fewer links someone has to click to know what it's about the better, but I really don't know of a place where we'd have already defined what should go in or not)
