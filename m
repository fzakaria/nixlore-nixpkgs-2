From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Mon, 07 Aug 2023 12:03:49 +0000
Message-ID: <246923.rc1285772981@nixpkgs.nixlore.dev>
In-Reply-To: <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev> <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#discussion_r1285772981
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -36,28 +38,166 @@ in {
> [...]
> +              description = lib.mdDoc ''
> +                Override the default search path for {manpage}`man(1)`,
> +                {manpage}`apropos(1)`, and {manpage}`makewhatis(8)`. It can be
> +                used multiple times to specify multiple paths, with the order
> +                determining the manual page search order.
> +                This is not recommended in favor of
> +                {option}`documentation.man.mandoc.manPath`, but if it's needed to
> +                specify the manpath in this way, put

```suggestion
                specify the manpath in this way, set
```
