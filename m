From: "pseudomuto" <pseudomuto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] vimplugins: add localvimrc, golden-ratio, and vim-rails
Date: Thu, 16 Jul 2020 13:15:56 +0000
Message-ID: <93251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93251
X-GitHub-Login: pseudomuto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update vimPlugins to include the following packages:

* https://github.com/embear/vim-localvimrc
* https://github.com/roman/golden-ratio
* https://github.com/tpope/vim-rails

###### Things done

Added packages with the following command:
```
GITHUB_API_TOKEN=<REDACTED> ./update.py \
  --add "embear/vim-localvimrc" \
  --add "roman/golden-ratio" \
  --add "tpope/vim-rails"
```
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93251
base-commit: bf9d9cef58c98cfab982c157505e307f3404c4b0
