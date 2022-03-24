From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Document `_module.args`
Date: Thu, 24 Mar 2022 10:51:24 +0000
Message-ID: <165540.rc834172292@nixpkgs.nixlore.dev>
In-Reply-To: <165540.patch.25de2935efce@nixpkgs.nixlore.dev>
References: <165540@nixpkgs.nixlore.dev> <165540.patch.25de2935efce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165540#discussion_r834172292
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -153,8 +154,74 @@ rec {
> [...]
> +                 <varname>specialArgs</varname> and its contents: The
> +                 <literal>specialArgs</literal> argument passed to
> +                 <literal>evalModules</literal>.
> +
> +                 For NixOS, this notably includes
> +                 <varname>modulesPath</varname>, which allows you to import
> +                 extra modules from the nixpkgs package tree without having to
> +                 know the path to it:

```suggestion
                 extra modules from the nixpkgs package tree without having to
                 somehow make the module aware of the location of the
                 <literal>nixpkgs</literal> or NixOS directories.
```
This should be moved into a freefrom option as well. It's ok to move this one later.
