From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: present how to create a vim-plugin overlay
Date: Sun, 11 Jul 2021 17:39:13 +0000
Message-ID: <126633.rc667513446@nixpkgs.nixlore.dev>
In-Reply-To: <126633.patch.800323c0c069@nixpkgs.nixlore.dev>
References: <126633@nixpkgs.nixlore.dev> <126633.patch.800323c0c069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126633#discussion_r667513446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -154,6 +154,22 @@ in
> [...]
> +plugin list:
> +```
> +pkgs/misc/vim-plugins/update.py -i vim-plugin-names -o generated.nix --no-commit
> +```
> +with the content of vim-plugin-names be like:
> +```
> +pwntester/octo.nvim
> +```

```suggestion
```ShellSession
$ pkgs/misc/vim-plugins/update.py -i vim-plugin-names -o generated.nix --no-commit
```
with the content of vim-plugin-names be like:
```ShellSession
$ pwntester/octo.nvim
```
```
