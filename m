From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] patchRcPath hooks: init and apply to package `root`
Date: Thu, 13 Oct 2022 03:37:36 +0000
Message-ID: <195359.rc994082508@nixpkgs.nixlore.dev>
In-Reply-To: <195359.rc993079821@nixpkgs.nixlore.dev>
References: <195359@nixpkgs.nixlore.dev> <195359.rc993079821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195359#discussion_r994082508
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/patch-activation-hooks.section.md b/doc/hooks/patch-activation-hooks.section.md
> @@ -0,0 +1,51 @@
> [...]
> +## Compatible shell languages {#sec-patchActivationHooks-shells}
> +
> +As the patch is language-specific, different hooks are plovided for different shells:
> +
> + - `patchActivationBash`: Bash, Ksh, Zsh and other shells supporting the Bash-like parameter expansions.
> + - `patchActivationCsh`: C Shell (Csh) scripts.
> + - `patchActivationFish`: Friendly Interactive Shell (Fish) scripts.
> + - `patchActivationPosix`: POSIX-conformant shells supporting the limited parameter expansions specified by the POSIX standard.

> This should move to the top, as in the other comment.

Addressed.

> It's not mandatory, but it would be worthwhile to link to the manuals or front pages of each specific shell.

Sounds great! There's currently no section for shell scripts in [Languages and Frameworks (chap-language-support)](https://nixos.org/manual/nixpkgs/unstable/#chap-language-support). Should we create one?
