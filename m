From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.octo-nvim: init at 2022-01-13
Date: Sun, 16 Jan 2022 06:11:47 +0000
Message-ID: <155181.c1013818152@nixpkgs.nixlore.dev>
In-Reply-To: <155181@nixpkgs.nixlore.dev>
References: <155181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155181#issuecomment-1013818152
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review is no longer happy with vim plugins from the looks of it.
Is `vim-addon-vim2nix` now an alias by chance?

```
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/joerg/.cache/nixpkgs-review/pr-155181/build.nix
error: attribute 'vim-addon-vim2nix' missing

       at /home/joerg/.cache/nixpkgs-review/pr-155181/nixpkgs/pkgs/misc/vim-plugins/vim-utils.nix:168:11:

          167|         # back to a string.
          168|         ( knownPlugins.${plugin} // { pname = plugin; })
             |           ^
          169|       else
(use '--show-trace' to show detailed location information)
```
