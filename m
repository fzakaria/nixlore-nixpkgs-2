From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Describe list arguments to submodule
Date: Thu, 03 Nov 2022 11:49:20 +0000
Message-ID: <199281.rc1012799740@nixpkgs.nixlore.dev>
In-Reply-To: <199281.patch.11f728668f5a@nixpkgs.nixlore.dev>
References: <199281@nixpkgs.nixlore.dev> <199281.patch.11f728668f5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199281#discussion_r1012799740
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -197,13 +197,15 @@ merging is handled.
> [...]
> -`types.submodule` *`o`*
> +`types.submodule` *`module`*
>  
> -:   A set of sub options *`o`*. *`o`* can be an attribute set, a function
> -    returning an attribute set, or a path to a file containing such a
> -    value. Submodules are used in composed types to create modular
> -    options. This is equivalent to
> +    This type is equivalent to

I think this sentence should come after the special `:` syntax that seems to mark the start of the definition, but also perhaps also move it one sentence later? Between here:

> to `imports`). Submodules can
