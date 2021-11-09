From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document how to leverages packages with extensions.
Date: Tue, 09 Nov 2021 22:37:53 +0000
Message-ID: <145011.rc746101216@nixpkgs.nixlore.dev>
In-Reply-To: <145011.rc746073258@nixpkgs.nixlore.dev>
References: <145011@nixpkgs.nixlore.dev> <145011.rc746073258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145011#discussion_r746101216
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/customizing-packages.section.md b/nixos/doc/manual/configuration/customizing-packages.section.md
> @@ -72,3 +97,6 @@ that depends on `emacs` will be passed your customised instance.
>  (However, the value `pkgs.emacs` in `nixpkgs.config.packageOverrides`
>  refers to the original rather than overridden instance, to prevent an
>  infinite recursion.)
> +
> +[0]: https://search.nixos.org/packages/query=python39Packages.requests
> +[1]: https://search.nixos.org/packages/query=passExtensions.pass-otp

Ok, sure! Can do!

Mind explaining why that is preferable? o.0
