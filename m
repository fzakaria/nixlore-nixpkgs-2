From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: 0.4.4 -> 0.5.0
Date: Tue, 29 Jun 2021 16:53:32 +0000
Message-ID: <110837.c870760130@nixpkgs.nixlore.dev>
In-Reply-To: <110837@nixpkgs.nixlore.dev>
References: <110837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110837#issuecomment-870760130
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream has an open PR to put the function call behind a feature guard ([neovim/neovim#14930](https://github.com/neovim/neovim/pull/14930)). It builds successfully:
> 
> ```
> $ nix build 'github:neovim/neovim/7e8a8482e8e474b9ec45c1bd147dd0b0f4ff03af?dir=contrib'
> $ ./result/bin/nvim --version
> NVIM v0.5.0-dev
> ...
> ```

Added it in https://github.com/NixOS/nixpkgs/pull/110837/commits/4069de517152e62aa1eed82bae8894edd60ca07c
