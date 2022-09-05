From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: present how to create a vim-plugin overlay
Date: Mon, 05 Sep 2022 11:03:16 +0000
Message-ID: <126633.rc962780198@nixpkgs.nixlore.dev>
In-Reply-To: <126633.patch.800323c0c069@nixpkgs.nixlore.dev>
References: <126633@nixpkgs.nixlore.dev> <126633.patch.800323c0c069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126633#discussion_r962780198
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -243,10 +231,23 @@ Alternatively, set the number of processes to a lower count to avoid rate-limiti
> [...]
>  
> -## Important repositories {#important-repositories}
> +## How to maintain an out-of-tree overlay of vim plugins ?
> +
> +You can use the updater script to generate basic packages out of a custom vim
> +plugin list:
> +```
> +pkgs/applications/editors/vim/plugins/update.py -i vim-plugin-names -o generated.nix --no-commit

Can you run this out of tree, i.e. with `nix-shell`? 

It would be a lot more helpful for readers of the manual, who do not want to contribute to Nixpkgs (and therefore will probably not have a checkout of `nixpkgs` available) but make use of this technique.
