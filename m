From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] chore: modernize PR template
Date: Tue, 07 Jul 2020 18:09:55 +0000
Message-ID: <92612.rc451052041@nixpkgs.nixlore.dev>
In-Reply-To: <92612.patch.4cb2da3f9745@nixpkgs.nixlore.dev>
References: <92612@nixpkgs.nixlore.dev> <92612.patch.4cb2da3f9745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92612#discussion_r451052041
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -13,16 +20,28 @@ Reviewing guidelines: https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/do
> [...]
> +- [ ] If available*: tested via one or more NixOS test(s) `GITHUB_TOKEN=<YOUR_TOKEN> nixpkgs-review pr -p nixosTests.<test> <package> <pr-number>` (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)
> +
> +- [ ] No documentation affected by this change
> +- [ ] Or: Ensured that relevant documentation is up to date
> +
>  - [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
> +
> +\* Note, that only few tests are available, if you'd want to write your own have a look at: https://github.com/NixOS/nixpkgs/issues/34987 and other tests throughout the source.

Second voice? or rather a comment?
