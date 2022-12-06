From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-full: rename from vim_configurable
Date: Tue, 06 Dec 2022 01:21:01 +0000
Message-ID: <204438.rc1040297571@nixpkgs.nixlore.dev>
In-Reply-To: <204438.patch.4e5ebcc3ed1d@nixpkgs.nixlore.dev>
References: <204438@nixpkgs.nixlore.dev> <204438.patch.4e5ebcc3ed1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204438#discussion_r1040297571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -10,12 +10,21 @@ At the moment we support two different methods for managing plugins:
>  - Vim packages (*recommended*)
>  - vim-plug (vim only)
>  
> +Two Vim packages are provided: use `vim` if you want something small,
> +use `vim-full` if you want features.

```suggestion
Right now two Vim packages are available: `vim` which has most features that require extra dependencies disabled and `vim-full` that has them enabled.
```
