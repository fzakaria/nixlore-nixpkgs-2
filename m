From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: present how to create a vim-plugin overlay
Date: Sun, 11 Sep 2022 16:57:32 +0000
Message-ID: <126633.rc967858261@nixpkgs.nixlore.dev>
In-Reply-To: <126633.rc962780198@nixpkgs.nixlore.dev>
References: <126633@nixpkgs.nixlore.dev> <126633.rc962780198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126633#discussion_r967858261
X-GitHub-Login: teto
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

That would be a logical followup indeed. Not sure how to expose that yet so I'll postponethe suggestion.
