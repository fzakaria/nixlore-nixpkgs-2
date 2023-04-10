From: "aorith" <aorith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.8.3 -> 0.9.0
Date: Mon, 10 Apr 2023 09:58:53 +0000
Message-ID: <225152.c1501627372@nixpkgs.nixlore.dev>
In-Reply-To: <225152@nixpkgs.nixlore.dev>
References: <225152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225152#issuecomment-1501627372
X-GitHub-Login: aorith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

M1 here too, seems to work fine with latest nixpkgs unstable + this patch, at least with the plugins that I use:

```
028 ~/githome/neovim-flake master
❯ nix run '.#' -- --version
warning: Git tree '/Users/aorith/githome/neovim-flake' is dirty
NVIM v0.9.0
Build type: Release
LuaJIT 2.1.0-beta3

   system vimrc file: "$VIM/sysinit.vim"
  fall-back for $VIM: "
/nix/store/fgjf4f0lvrwi6xvbyb10wfph2msai0q1-neovim-unwrapped-0.9.0/share/nvim
"

Run :checkhealth for more info
```
