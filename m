From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/debug: throw functions that have been deprecated since 2018
Date: Fri, 07 Oct 2022 20:41:57 +0000
Message-ID: <194780.rc990485582@nixpkgs.nixlore.dev>
In-Reply-To: <194780.rc990454356@nixpkgs.nixlore.dev>
References: <194780@nixpkgs.nixlore.dev> <194780.rc990454356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194780#discussion_r990485582
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/debug.nix b/lib/debug.nix
> @@ -206,86 +206,63 @@ rec {
> [...]
>    # -- DEPRECATED --
>  
> -  traceShowVal = x: trace (showVal x) x;
> -  traceShowValMarked = str: x: trace (str + showVal x) x;
> +  traceShowVal =
> +    throw ( "`traceShowVal` is deprecated "
> +          + "and will be removed in release 23.05. "
> +          + "Please use `FILL IN`." );

These used showVal which had a warning already so imo its good enough.
