From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add additional vim plugins
Date: Sun, 23 Aug 2020 16:56:04 +0000
Message-ID: <96044.c678797974@nixpkgs.nixlore.dev>
In-Reply-To: <96044@nixpkgs.nixlore.dev>
References: <96044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96044#issuecomment-678797974
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

markbar is failing, I created https://github.com/Yilin-Yang/vim-markbar/pull/23 to fix it.

```
builder for '/nix/store/1rx1hdsw7mpig83x1ndqkfgr9afmarky-vimplugin-vim-markbar-2020-05-10.drv' failed with exit code 1; last 10 log lines:
  unpacking sources
  unpacking source archive /nix/store/qfl0s4jazv3ar4whrxzqjvvbgy100qfp-source
  source root is source
  patching sources
  configuring
  building
  installing
  Building help tags
  Error detected while processing command line:
  E154: Duplicate tag "g:markbar_foldopen" in file /nix/store/1xvh545n22z6x4amsa1824jiy0girh09-vimplugin-vim-markbar-2020-05-10/share/vim-plugins/vim-markbar/doc/vim-markbar.txtFailed to build help tags!
cannot build derivation '/nix/store/xpgyqpxzyrnvnr7k3001fj1xf8d1v2zw-env.drv': 1 dependencies couldn't be built
[5 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/xpgyqpxzyrnvnr7k3001fj1xf8d1v2zw-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/96044
1 package failed to build:
vimPlugins.vim-markbar

2 packages built:
vimPlugins.vim-merginal vimPlugins.vim-twiggy
```
