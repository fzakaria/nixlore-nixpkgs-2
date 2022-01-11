From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim setup broken on unstable
Date: Tue, 11 Jan 2022 06:53:38 +0000
Message-ID: <154299.c1009648638@nixpkgs.nixlore.dev>
In-Reply-To: <154299@nixpkgs.nixlore.dev>
References: <154299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154299#issuecomment-1009648638
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so the `customRc`/`customRC` messup was my bad.

Now I get

```
builder for '/nix/store/7z3618bijsy3x3920i52yrl6h20m80xx-neovim-0.6.1.drv' failed with exit code 1; last 10 log lines:
  line    8:
  E117: Unknown function: funcref#Function
  line    9:
  E117: Unknown function: funcref#Function
  line   15:
  E117: Unknown function: funcref#Function
  E116: Invalid arguments for function actions#AddAction
  remote/host: python3 host registered plugins []
  remote/host: generated rplugin manifest: /nix/store/dc05iz4q3qzlhaj32zs4w26gd6mxsizn-neovim-0.6.1/rplugin.vim
  Generating rplugin.vim failed!
cannot build derivation '/nix/store/d6x4nicvwx8jq9zy2fl2d6c6hs98541g-nvim.drv': 1 dependencies couldn't be built
```
