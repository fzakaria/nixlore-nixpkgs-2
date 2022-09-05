From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: present how to create a vim-plugin overlay
Date: Mon, 05 Sep 2022 11:05:35 +0000
Message-ID: <126633.rc962781972@nixpkgs.nixlore.dev>
In-Reply-To: <126633.patch.800323c0c069@nixpkgs.nixlore.dev>
References: <126633@nixpkgs.nixlore.dev> <126633.patch.800323c0c069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126633#discussion_r962781972
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -148,7 +148,8 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>  - The `meta.mainProgram` attribute of packages in `wineWowPackages` now defaults to `"wine64"`.
>  
>  - (Neo)Vim can not be configured with `configure.pathogen` anymore to reduce maintainance burden.
> -Use `configure.packages` instead.
> +Use `configure.packages` instead. Neovim can not be configured with plug anymore
> +too (still works for vim).

```suggestion
  Use `configure.packages` instead.
- Neovim can not be configured with plug anymore (still works for vim).
```
