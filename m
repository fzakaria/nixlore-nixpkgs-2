From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Tue, 27 Sep 2022 15:03:02 +0000
Message-ID: <177272.rc981365972@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r981365972
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -113,26 +113,63 @@ let
> [...]
> -      default = true;
> +      default = false;
>        description = ''
> -        Whether to check that the `meta` attribute of derivations are correct during evaluation time.
> +        Whether to print all ignored warnings during evaluation with `builtins.trace`. This allows you to
> +        not forget about them but without breaking evaluation.
> +
> +        Note that this will be default enabled in the future, make sure you explicitly disable it if you don't

```suggestion
        Note that this will enabled by default in the future, make sure you explicitly disable it if you don't
```
