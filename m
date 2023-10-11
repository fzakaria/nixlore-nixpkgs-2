From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: add missing nix-prefetch-git dependency
Date: Wed, 11 Oct 2023 13:55:04 +0000
Message-ID: <260096.c1757750805@nixpkgs.nixlore.dev>
In-Reply-To: <260096@nixpkgs.nixlore.dev>
References: <260096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260096#issuecomment-1757750805
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oopsie
```
path is '/nix/store/zpwy83am2h86574zynp1fp9mz6cqs3nr-2b786703eef9f82ae7a56f3de4ee43e1e5efaaa5.tar.gz'
path is '/nix/store/23njg50yl12bwy26b57q0b9686pmj60q-95c5b25066efb34c75bce78698baa371fe0ee7c2.tar.gz'
path is '/nix/store/23njg50yl12bwy26b57q0b9686pmj60q-95c5b25066efb34c75bce78698baa371fe0ee7c2.tar.gz'
path is '/nix/store/r9rxy0z75s7w8f66w2315h7v3q96r4lm-f7b71f31d2ffa91715964b14b41ad4009d4d97f6.tar.gz'
path is '/nix/store/r9rxy0z75s7w8f66w2315h7v3q96r4lm-f7b71f31d2ffa91715964b14b41ad4009d4d97f6.tar.gz'
path is '/nix/store/wxgdaxq7x15rqkr4gz81g9k06hbmcqzi-b0c31bd73a6d1026765e659bd0a62c625ec057ad.tar.gz'
path is '/nix/store/wxgdaxq7x15rqkr4gz81g9k06hbmcqzi-b0c31bd73a6d1026765e659bd0a62c625ec057ad.tar.gz'
path is '/nix/store/9gcnfrxl44gjvdfsrjkgd3q1qln5rzmd-7fd86b7164442d3b5ec2c81b2694d040e716b5cf.tar.gz'
path is '/nix/store/9gcnfrxl44gjvdfsrjkgd3q1qln5rzmd-7fd86b7164442d3b5ec2c81b2694d040e716b5cf.tar.gz'
committing to nixpkgs "vimPlugins: update"
1344 plugins were checked
updated pkgs/applications/editors/vim/plugins/generated.nix
no changes in working tree to commit
updating nvim-treesitter grammars
Traceback (most recent call last):
  File "/nix/store/59hks209ql7adgw2hx6p2czr36nbyqiy-vim-plugins-updater-0.1/bin/..vim-plugins-updater-wrapped-wrapped", line 163, in <module>
    main()
  File "/nix/store/59hks209ql7adgw2hx6p2czr36nbyqiy-vim-plugins-updater-0.1/bin/..vim-plugins-updater-wrapped-wrapped", line 159, in main
    editor.run()
  File "/nix/store/59hks209ql7adgw2hx6p2czr36nbyqiy-vim-plugins-updater-0.1/lib/pluginupdate.py", line 560, in run
    getattr(self, command)(args)
  File "/nix/store/59hks209ql7adgw2hx6p2czr36nbyqiy-vim-plugins-updater-0.1/bin/..vim-plugins-updater-wrapped-wrapped", line 134, in update
    lockfile = os.path.join(args.nixpkgs.join(NIXPKGS_NVIMTREESITTER_FOLDER, "lockfile.json"))
TypeError: str.join() takes exactly one argument (2 given)
```
