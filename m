From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPluginsUpdater: add missing nix-prefetch-git dependency
Date: Fri, 06 Oct 2023 12:15:10 +0000
Message-ID: <259005.c1750540429@nixpkgs.nixlore.dev>
In-Reply-To: <259005@nixpkgs.nixlore.dev>
References: <259005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259005#issuecomment-1750540429
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, this is the actual error message:
```
committing to nixpkgs "vimPlugins: update"
path is '/nix/store/h5zi4ir02bfbmwgq11lf158n7ynj5fs2-4724694bc03ce1148860a46d9d77c3664d8188ab.tar.gz'
1344 plugins were checked
updated pkgs/applications/editors/vim/plugins/generated.nix
committing to nixpkgs "vimPlugins: resolve github repository redirects"
updating nvim-treesitter grammars
Traceback (most recent call last):
  File "/nix/store/n0x2paymmm4qlrg6c13adkh4hjn307hz-vim-plugins-updater-0.1/bin/..vim-plugins-updater-wrapped-wrapped", line 162, in <module>
    main()
  File "/nix/store/n0x2paymmm4qlrg6c13adkh4hjn307hz-vim-plugins-updater-0.1/bin/..vim-plugins-updater-wrapped-wrapped", line 158, in main
    editor.run()
  File "/nix/store/n0x2paymmm4qlrg6c13adkh4hjn307hz-vim-plugins-updater-0.1/lib/pluginupdate.py", line 560, in run
    getattr(self, command)(args)
  File "/nix/store/n0x2paymmm4qlrg6c13adkh4hjn307hz-vim-plugins-updater-0.1/bin/..vim-plugins-updater-wrapped-wrapped", line 134, in update
    lockfile = json.load(open(args.nixpkgs.join(NVIM_TREESITTER_GENERATED_FILE, "lockfile.json")))
NameError: name 'NVIM_TREESITTER_GENERATED_FILE' is not defined. Did you mean: 'NVIM_TREESITTER_GENERATED_NIX'?
```
