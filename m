From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: present how to create a vim-plugin overlay
Date: Mon, 05 Sep 2022 11:04:15 +0000
Message-ID: <126633.rc962781019@nixpkgs.nixlore.dev>
In-Reply-To: <126633.patch.800323c0c069@nixpkgs.nixlore.dev>
References: <126633@nixpkgs.nixlore.dev> <126633.patch.800323c0c069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126633#discussion_r962781019
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -243,10 +231,23 @@ Alternatively, set the number of processes to a lower count to avoid rate-limiti
> [...]
> +## How to maintain an out-of-tree overlay of vim plugins ?
> +
> +You can use the updater script to generate basic packages out of a custom vim
> +plugin list:
> +```
> +pkgs/applications/editors/vim/plugins/update.py -i vim-plugin-names -o generated.nix --no-commit
> +```
> +with the contents of "vim-plugin-names" being for example:

Please use monospace for code tokens, filenames or commands.

```suggestion
with the contents of `vim-plugin-names` being for example:
```
