From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.vim-bbye: init at 2018-03-03
Date: Fri, 12 Feb 2021 08:49:37 +0000
Message-ID: <112870.c778062981@nixpkgs.nixlore.dev>
In-Reply-To: <112870@nixpkgs.nixlore.dev>
References: <112870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112870#issuecomment-778062981
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112870` at 9cdd7aed run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- spacevim <https://gist.github.com/a42e74445c0ffa57e261e379779a939b>
- vimPlugins.vim-clap <https://gist.github.com/1d1f7a27013c4575c9a35ecbc77cef71>

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/overrides.nix:741:5:
```
    |
741 |     meta.platforms = lib.platforms.all;
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/overrides.nix:741:5:
```
    |
741 |     meta.platforms = lib.platforms.all;
    |     ^
```
