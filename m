From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPluginsUpdater: fix treesitter updates
Date: Sun, 15 Oct 2023 14:48:07 +0000
Message-ID: <260927.c1763412718@nixpkgs.nixlore.dev>
In-Reply-To: <260927@nixpkgs.nixlore.dev>
References: <260927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260927#issuecomment-1763412718
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
path is '/nix/store/9gcnfrxl44gjvdfsrjkgd3q1qln5rzmd-7fd86b7164442d3b5ec2c81b2694d040e716b5cf.tar.gz'
committing to nixpkgs "vimPlugins: update"
path is '/nix/store/rsnxxzavk1xpjcm0zwilzfz1by0sjh24-53e1637a864cb7e8f21af107b8073bc8b24acd11.tar.gz'
1345 plugins were checked
updated pkgs/applications/editors/vim/plugins/generated.nix
committing to nixpkgs "vimPlugins: resolve github repository redirects"
updating nvim-treesitter grammars
Traceback (most recent call last):
  File "/nix/store/ffiqqhi7r079agd3mmpwbmwc9ivswa4i-vim-plugins-updater-0.1/bin/..vim-plugins-updater-wrapped-wrapped", line 170, in <module>
    main()
  File "/nix/store/ffiqqhi7r079agd3mmpwbmwc9ivswa4i-vim-plugins-updater-0.1/bin/..vim-plugins-updater-wrapped-wrapped", line 166, in main
    editor.run()
  File "/nix/store/ffiqqhi7r079agd3mmpwbmwc9ivswa4i-vim-plugins-updater-0.1/lib/pluginupdate.py", line 559, in run
    getattr(self, command)(args)
  File "/nix/store/ffiqqhi7r079agd3mmpwbmwc9ivswa4i-vim-plugins-updater-0.1/bin/..vim-plugins-updater-wrapped-wrapped", line 142, in update
    generated = treesitter.update_grammars(nvim_treesitter_dir)
  File "/nix/store/ffiqqhi7r079agd3mmpwbmwc9ivswa4i-vim-plugins-updater-0.1/lib/treesitter.py", line 77, in update_grammars
    with open(lockfile_path) as lockfile_fd:
FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/gk88yizs5720sgbgzszyp0vz3dyg3rn8-source\n/lockfile.json'
```
Almost !
