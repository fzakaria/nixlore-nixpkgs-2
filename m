From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim, libuv: add debug output
Date: Sun, 05 Mar 2023 17:17:34 +0000
Message-ID: <219400.c1455150162@nixpkgs.nixlore.dev>
In-Reply-To: <219400@nixpkgs.nixlore.dev>
References: <219400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219400#issuecomment-1455150162
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with `git-extras` installed:
```
git clone https://github.com/NixOS/nixpkgs
cd nixpkgs
git pr https://github.com/NixOS/nixpkgs/pull/219400
nix-build -A neovim
```
the compiled neovim is `./result/bin/nvim`
