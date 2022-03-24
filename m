From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Document `_module.args`
Date: Thu, 24 Mar 2022 10:24:33 +0000
Message-ID: <165540.rc834147893@nixpkgs.nixlore.dev>
In-Reply-To: <165540.patch.25de2935efce@nixpkgs.nixlore.dev>
References: <165540@nixpkgs.nixlore.dev> <165540.patch.25de2935efce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165540#discussion_r834147893
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -153,8 +154,74 @@ rec {
> [...]
> +            '';
> +            # TODO: Change the type of this option to a submodule with a
> +            # freeformType, so that individual arguments can be documented
> +            # separately
> +            description = ''
> +              Additional arguments passed to each module in addition to ones
> +              like <literal>lib</literal>, <literal>config</literal>,
> +              <literal>pkgs</literal>, <literal>modulesPath</literal> for

These are NixOS-specific and don't belong in the generated documentation of other configuration systems.
They are better documented as freeform options.

```suggestion
```
