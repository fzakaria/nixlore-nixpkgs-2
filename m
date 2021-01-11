From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Mon, 11 Jan 2021 19:19:51 +0000
Message-ID: <108947.rc555281799@nixpkgs.nixlore.dev>
In-Reply-To: <108947.patch.1ef2f2924b4c@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev> <108947.patch.1ef2f2924b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#discussion_r555281799
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -29,6 +45,14 @@ in
>          type = types.bool;
>        };
>  
> +      translateEnvironment = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Whether to translate the configured environment to native fish.

```suggestion
          If enabled, the configured environment will be translated to native fish using <link xlink:href="https://github.com/bouk/babelfish">babelfish</link>. Otherwise, <link xlink:href="https://github.com/oh-my-fish/plugin-foreign-env">foreign-env</link> will be used.
```
