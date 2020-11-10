From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] tree-wide: unify Bash completions outputs
Date: Tue, 10 Nov 2020 14:52:21 +0000
Message-ID: <103315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103315
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `$out/share/bash-completion/completions` to store Bash completions

###### Motivation for this change

Unify the outputs. Some derivations were outputting the completions in `$out/etc/bash_completion.d` for example.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

--- Packages building ---

* [x] gammu
* [x] prevo-tools
* [x] todo-txt-cli
* [x] gitAndTools.git-bug
* [x] gitAndTools.git-stree
* [x] gitAndTools.git
* [x] gitAndTools.top-git
* [x] purescript
* [x] backblaze-b2
* [ ] ceph-client - was already broken
* [x] trace-cmd
* [x] awscli
* [x] awscli2
* [x] google-cloud-sdk
* [x] tarsnap
* [x] btrfs-progs
* [x] yandex-disk
* [x] gibo
* [x] powerline-rs
* [x] pass.extensions.pass-import
* [x] pass.extensions.pass-update
* [x] awsebcli
* [x] nixos-container
* [x] perlPackages.AppClusterSSH

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103315
base-commit: 41006ede404b1fda66ac22a3b094cebad76fb937
