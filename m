From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim setup broken on unstable
Date: Tue, 11 Jan 2022 06:34:34 +0000
Message-ID: <154299.c1009640364@nixpkgs.nixlore.dev>
In-Reply-To: <154299@nixpkgs.nixlore.dev>
References: <154299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154299#issuecomment-1009640364
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On f603f36ca2e12e69f6d48602c2ddc2c30544b407 if I `rg customRc` I get:
```
pkgs/misc/vim-plugins/vim-utils.nix
261:        customRc = ''let mapleader = " "'';

pkgs/applications/editors/neovim/wrapper.nix
28:    # it will append "-u <customRc>" to the wrapped arguments
```
but both matches are documentation.... weird!
