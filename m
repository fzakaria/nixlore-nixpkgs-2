From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Describe list arguments to submodule
Date: Sun, 06 Nov 2022 10:53:12 +0000
Message-ID: <199281.rc1014807804@nixpkgs.nixlore.dev>
In-Reply-To: <199281.patch.11f728668f5a@nixpkgs.nixlore.dev>
References: <199281@nixpkgs.nixlore.dev> <199281.patch.11f728668f5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199281#discussion_r1014807804
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -197,13 +197,16 @@ merging is handled.
> [...]
>  
> -:   A set of sub options *`o`*. *`o`* can be an attribute set, a function
> -    returning an attribute set, or a path to a file containing such a
> -    value. Submodules are used in composed types to create modular
> -    options. This is equivalent to
> +:   A nested module evaluation, containing its own set of options.
> +    `module` can either be a single module (in the form of an attribute
> +    set, a function, or a path), or as a list of modules (which then

```suggestion
    set, a function, or a path), or a list of modules (which then
```
