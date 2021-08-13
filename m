From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Luarocks nix bump
Date: Fri, 13 Aug 2021 13:18:45 +0000
Message-ID: <132004.c898452144@nixpkgs.nixlore.dev>
In-Reply-To: <132004@nixpkgs.nixlore.dev>
References: <132004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132004#issuecomment-898452144
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ sudo nixos-rebuild switch --upgrade --show-trace
. . .
building '/nix/store/axl3dqaqhwfc6gjqnh44rvwmpwj35j53-lua5.1-plenary.nvim-scm-1.drv'...
unpacking sources
unpacking source archive /nix/store/jbwlgm4fnb5kalgfhccqx60688lp86my-plenary.nvim-adf9d62
source root is plenary.nvim-adf9d62
patching sources
configuring
building
installing

cp: cannot stat 'lua/plenary/popup.lua': No such file or directory

Error: Build error: Failed installing lua/plenary/popup.lua in /nix/store/dqa8ip5nc0g7z2dxccqf0ksfx035w1yz-lua5.1-plenary.nvim-scm-1/plenary.nvim-scm-1-rocks/plenary.nvim/scm-1/lua/plenary/popup.lua: Failed copying lua/plenary/popup.lua to /nix/store/dqa8ip5nc0g7z2dxccqf0ksfx035w1yz-lua5.1-plenary.nvim-scm-1/plenary.nvim-scm-1-rocks/plenary.nvim/scm-1/lua/plenary/popup.lua
```

This related?
