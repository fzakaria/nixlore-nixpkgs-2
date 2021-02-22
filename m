From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add coc-{clangd,cmake,texlab}
Date: Mon, 22 Feb 2021 01:20:26 +0000
Message-ID: <113966.c782977571@nixpkgs.nixlore.dev>
In-Reply-To: <113966@nixpkgs.nixlore.dev>
References: <113966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113966#issuecomment-782977571
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113966` at ee74a4f5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- spacevim <https://gist.github.com/86d821f106cd58e9a02e40b7764b8312>
- vimPlugins.coc-clangd <https://gist.github.com/b9cb1ac9cc3e67821facb09503e3c792>
- vimPlugins.coc-cmake <https://gist.github.com/11b1135cc7c2511f7723740b69f74df2>
- vimPlugins.coc-texlab <https://gist.github.com/ed5490156d3391dd9aeb56ded4297d42>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/overrides.nix:833:37:
```
    |
833 |       inherit (nodePackages.${name}) version meta;
    |                                     ^
```
