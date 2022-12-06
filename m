From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-full: rename from vim_configurable
Date: Tue, 06 Dec 2022 01:21:33 +0000
Message-ID: <204438.rc1040297784@nixpkgs.nixlore.dev>
In-Reply-To: <204438.patch.4e5ebcc3ed1d@nixpkgs.nixlore.dev>
References: <204438@nixpkgs.nixlore.dev> <204438.patch.4e5ebcc3ed1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204438#discussion_r1040297784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
> @@ -1,5 +1,5 @@
>  # run tests by building `neovim.tests`
> -{ vimUtils, vim_configurable, writeText, neovim, vimPlugins
> +{ vimUtils, vim-full, writeText, neovim, vimPlugins

```suggestion
{ vimUtils, writeText, neovim, vimPlugins
```
If it is unused we might as well remove it
