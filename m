From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.pygls: 0.9.0 -> 0.9.1
Date: Thu, 01 Oct 2020 02:40:27 +0000
Message-ID: <99216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99216
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Upgrade to the latest version: https://github.com/openlawlibrary/pygls/releases/tag/v0.9.1

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
  ```shell
  $ nix-env -f /home/kira/.cache/nixpkgs-review/rev-e4a70831a72f434b9d7bedf2bfbd21f5ed0f69c9/nixpkgs -qaP --xml --out-path --show-trace --meta
  3 packages updated:
  cmake-language-server python37Packages.pygls (0.9.0 → 0.9.1) python38Packages.pygls (0.9.0 → 0.9.1)
  
  $ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/kira/.cache/nixpkgs-review/rev-e4a70831a72f434b9d7bedf2bfbd21f5ed0f69c9/build.nix
  3 packages built:
  cmake-language-server python37Packages.pygls python38Packages.pygls
  ```
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
  No binary files

- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99216
base-commit: 5e99485b3d9bde2f833a5a0845fb666f5f02ea4c
