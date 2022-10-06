From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.lazyFunction: init
Date: Thu, 06 Oct 2022 09:10:12 +0000
Message-ID: <194514.rc988766748@nixpkgs.nixlore.dev>
In-Reply-To: <194514.rc988426991@nixpkgs.nixlore.dev>
References: <194514@nixpkgs.nixlore.dev> <194514.rc988426991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194514#discussion_r988766748
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -467,6 +471,29 @@ rec {
>      then v
>      else k: v;
>  
> +  /*
> +    Make an function with a "set pattern" delay its evaluation of the attribute
> +    set in the argument.

I've rewritten the docs to be more explicit. I wish I could add a link to the definition of _set pattern_ in the Nix manual, but it's not linkable, and not structured as a definition. :(
