From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib: Use Nix's static scope checking, fix error message, optimize
Date: Thu, 22 Oct 2020 12:13:04 +0000
Message-ID: <101139.rc510110270@nixpkgs.nixlore.dev>
In-Reply-To: <101139.rc510044558@nixpkgs.nixlore.dev>
References: <101139@nixpkgs.nixlore.dev> <101139.rc510044558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101139#discussion_r510110270
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/debug.nix b/lib/debug.nix
> @@ -14,9 +14,25 @@
> [...]
> +    elem
> +    generators
> +    head
> +    id
> +    isDerivation
> +    isFunction
> +    mapAttrs
> +    trace;

Let’s do it in a followup then.
