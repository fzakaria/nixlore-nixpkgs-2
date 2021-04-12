From: "hoppla20" <hoppla20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Add vim plugins
Date: Mon, 12 Apr 2021 16:05:57 +0000
Message-ID: <119235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119235
X-GitHub-Login: hoppla20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adding Vim Plugins
- [LeaderF](https://github.com/Yggdroot/LeaderF)
- [wildfire.vim](https://github.com/gcmt/wildfire.vim)
- [suda.vim](https://github.com/lambdalisue/suda.vim)
- [playground](https://github.com/nvim-treesitter/playground)
- [vim-xtabline](https://github.com/mg979/vim-xtabline)
- [vim-helm](https://github.com/towolf/vim-helm)
- [lazygit-nvim](https://github.com/kdheepak/lazygit.nvim)

I followed the following [documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#adding-new-plugins-to-nixpkgs) for adding the plugins. I also added the plugins to my vim configuration and did some testing with each plugin. Do I have to do more tests/checks or is this okay for vim plugins?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119235
base-commit: 68e02d17576d420b10eb5a92c53b02054bc6712e
