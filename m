From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] PULL_REQUEST_TEMPLATE.md: Elaborate on testing
Date: Mon, 01 Nov 2021 06:35:39 +0000
Message-ID: <144033.rc739984894@nixpkgs.nixlore.dev>
In-Reply-To: <144033.patch.c7043de51d0f@nixpkgs.nixlore.dev>
References: <144033@nixpkgs.nixlore.dev> <144033.patch.c7043de51d0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144033#discussion_r739984894
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -21,9 +21,13 @@ Reviewing guidelines: https://nixos.org/manual/nixpkgs/unstable/#chap-reviewing-
>    - [ ] x86_64-darwin
>    - [ ] aarch64-darwin
>  - [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
> -- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
> +- [ ] Tested, as applicable:
> +  - [ ] [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
> +  - [ ] and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)

Both kinds of tests end up inside `foo.tests` nowadays, right?  So I might be inclined to formulate it that way, though I suspect that in many packages `passthru.tests` still isn't populated.
