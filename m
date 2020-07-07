From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] chore: modernize PR template
Date: Tue, 07 Jul 2020 20:19:34 +0000
Message-ID: <92612.rc451119296@nixpkgs.nixlore.dev>
In-Reply-To: <92612.patch.4cb2da3f9745@nixpkgs.nixlore.dev>
References: <92612@nixpkgs.nixlore.dev> <92612.patch.4cb2da3f9745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92612#discussion_r451119296
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -13,16 +20,31 @@ Reviewing guidelines: https://hydra.nixos.org/job/nixpkgs/trunk/manual/latest/do
> [...]
>  ###### Things done
> 
> -
> +<!--
> +Requirements:
> +- install `nixpkgs-review` for good with `nix-env -f '<nixpkgs>' -iA nixpkgs-review`
> +- consult usage documentation: https://github.com/Mic92/nixpkgs-review#usage
> +- setup github api token: https://github.com/Mic92/nixpkgs-review#github-api-token

I think we can skip this step. The github token is only required for advanced features.
