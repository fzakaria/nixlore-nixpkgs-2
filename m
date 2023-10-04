From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPluginsUpdater: add missing nix-prefetch-git dependency
Date: Wed, 04 Oct 2023 14:22:14 +0000
Message-ID: <259005.c1746982253@nixpkgs.nixlore.dev>
In-Reply-To: <259005@nixpkgs.nixlore.dev>
References: <259005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259005#issuecomment-1746982253
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error message for the second bug:
```
path is '/nix/store/9gcnfrxl44gjvdfsrjkgd3q1qln5rzmd-7fd86b7164442d3b5ec2c81b2694d040e716b5cf.tar.gz'
committing to nixpkgs "vimPlugins: update"
1344 plugins were checked
updated pkgs/applications/editors/vim/plugins/generated.nix
no changes in working tree to commit
updating nvim-treesitter grammars
Traceback (most recent call last):
  File "/nix/store/5mzm2wv4vvp3c7a7i2rgh5cjybadds1w-vim-plugins-updater-0.1/bin/..vim-plugins-updater-wrapped-wrapped", line 162, in <module>
    main()
  File "/nix/store/5mzm2wv4vvp3c7a7i2rgh5cjybadds1w-vim-plugins-updater-0.1/bin/..vim-plugins-updater-wrapped-wrapped", line 158, in main
    editor.run()
  File "/nix/store/5mzm2wv4vvp3c7a7i2rgh5cjybadds1w-vim-plugins-updater-0.1/lib/pluginupdate.py", line 560, in run
    getattr(self, command)(args)
  File "/nix/store/5mzm2wv4vvp3c7a7i2rgh5cjybadds1w-vim-plugins-updater-0.1/bin/..vim-plugins-updater-wrapped-wrapped", line 134, in update
    lockfile = json.load(open(args.nixpkgs.join(os.environ["NVIM_TREESITTER"], "lockfile.json")))
  File "/nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/lib/python3.10/os.py", line 680, in __getitem__
    raise KeyError(key) from None
KeyError: 'NVIM_TREESITTER
```
