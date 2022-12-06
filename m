From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-full: rename from vim_configurable
Date: Tue, 06 Dec 2022 01:19:47 +0000
Message-ID: <204438.rc1040297022@nixpkgs.nixlore.dev>
In-Reply-To: <204438.patch.4e5ebcc3ed1d@nixpkgs.nixlore.dev>
References: <204438@nixpkgs.nixlore.dev> <204438.patch.4e5ebcc3ed1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204438#discussion_r1040297022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -10,12 +10,21 @@ At the moment we support two different methods for managing plugins:
> [...]
> +Two Vim packages are provided: use `vim` if you want something small,
> +use `vim-full` if you want features.
> +
> +::: {.note}
> +`vim_configurable` is an alias for `vim-full` and refers to the fact that its
> +build-time features are configurable. It has nothing to do with user configuration,
> +and both the `vim` and `vim-full` packages can be customized as explained in the next section.
> +:::

```suggestion
::: {.note}
`vim_configurable` is a deprecated alias for `vim-full` and refers to the fact that its
build-time features are configurable. It has nothing to do with user configuration,
and both the `vim` and `vim-full` packages can be customized as explained in the next section.
:::
```
