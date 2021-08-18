From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CHICKEN docs and updates
Date: Wed, 18 Aug 2021 20:51:48 +0000
Message-ID: <134514.rc691594339@nixpkgs.nixlore.dev>
In-Reply-To: <134514.patch.5bbb538e7261@nixpkgs.nixlore.dev>
References: <134514@nixpkgs.nixlore.dev> <134514.patch.5bbb538e7261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134514#discussion_r691594339
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/chicken.section.md b/doc/languages-frameworks/chicken.section.md
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +```
> +
> +## Updating Eggs
> +
> +nixpkgs does not know about all eggs, but includes support for
> +[egg2nix](https://github.com/the-kenny/egg2nix), which can be used to
> +automatically include published eggs.

I think it's a bit clearer like this (or similar):

```suggestion
nixpkgs only knows about a subset of all published eggs. It uses
[egg2nix](https://github.com/the-kenny/egg2nix) to generate a
package set from a list of eggs to include.
```
