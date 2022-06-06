From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleirc, nixos/teleirc: init
Date: Mon, 06 Jun 2022 14:25:01 +0000
Message-ID: <150771.rc890204232@nixpkgs.nixlore.dev>
In-Reply-To: <150771.rc775030038@nixpkgs.nixlore.dev>
References: <150771@nixpkgs.nixlore.dev> <150771.rc775030038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150771#discussion_r890204232
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -123,6 +123,55 @@ rec {
> [...]
> +
> +      singleAtom = nullOr (oneOf [
> +        bool
> +        int
> +        float
> +        str
> +      ]) // {
> +        description = "atom (null, bool, int, float or string)";

> > > In presumable order of likelihood.

> >Should I modify both?

> Feel free.

I prefer to keep the order like this then.

That was the only remaining issue so I believe this thread is resolved
