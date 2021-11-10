From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Document how to leverages packages with extensions.
Date: Wed, 10 Nov 2021 10:23:27 +0000
Message-ID: <145011.rc746449792@nixpkgs.nixlore.dev>
In-Reply-To: <145011.rc746073258@nixpkgs.nixlore.dev>
References: <145011@nixpkgs.nixlore.dev> <145011.rc746073258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145011#discussion_r746449792
X-GitHub-Login: SuperSandro2000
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

We don't really do that somewhere else and the link is right where you use it. Also we don't need to maintain a link list at the end of the file.
