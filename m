From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim uv_dlopen cannot open libstdc++
Date: Mon, 31 Jul 2023 10:18:19 +0000
Message-ID: <207003.c1658084049@nixpkgs.nixlore.dev>
In-Reply-To: <207003@nixpkgs.nixlore.dev>
References: <207003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207003#issuecomment-1658084049
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution seems to have been found on [this issue](https://github.com/NixOS/nixpkgs/issues/130152#issue-944062384).

Solution:

``` sh
nix-shell -p gcc --run "nvim -c 'TSUpdate all'"
```
