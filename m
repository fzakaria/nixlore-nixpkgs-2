From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: Add parentheses where description is ambiguous
Date: Sat, 17 Sep 2022 18:12:42 +0000
Message-ID: <191353.rc973613553@nixpkgs.nixlore.dev>
In-Reply-To: <191353.patch.1cbe950384a2@nixpkgs.nixlore.dev>
References: <191353@nixpkgs.nixlore.dev> <191353.patch.1cbe950384a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191353#discussion_r973613553
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -158,10 +164,36 @@ rec {
> [...]
> +  # descriptions of types.
> +  #
> +  # Parameters
> +  #
> +  #     optionDescriptionPhase unparenthesize optionType
> +  #
> +  # `unparenthesize`: A function that returns true when the passed
> +  # its argument, the description class, will fit unambiguously into the

There seems to be a typo with:
> ... when the passed its argument, ...
