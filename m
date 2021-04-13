From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: cleanup overrides
Date: Tue, 13 Apr 2021 19:40:37 +0000
Message-ID: <119356.rc612726406@nixpkgs.nixlore.dev>
In-Reply-To: <119356.rc612694160@nixpkgs.nixlore.dev>
References: <119356@nixpkgs.nixlore.dev> <119356.rc612694160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119356#discussion_r612726406
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -1,146 +1,91 @@
> [...]
> +, fzf # fzfWrapper
> +, gnome3 # vCoolor-vim
> +, khard # deoplete-khard
> +, languagetool # lens-vim, vim-grammarous
> +, llvmPackages # clang_complete, clighter8
> +, meson # meson
> +, nim # fruzzy
> +, nodePackages # coc-*

Good old edge cases :p

I think both would be reasonable. I put this here, since it's being used exclusively to get the source for all the `coc` plugins. I'm inclined to leave it here, but I'm happy to move it if you still think is should go in the languages section.
