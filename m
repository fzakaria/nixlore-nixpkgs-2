From: "fuzzypixelz" <fuzzypixelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] remove ant-dracula-theme alias
Date: Sat, 09 Jan 2021 04:17:29 +0000
Message-ID: <108826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108826
X-GitHub-Login: fuzzypixelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The attribute name for the "Ant Dracula" theme in `all-packages.nix` is still `ant-dracula-theme`, while `aliases.nix` throws an error if a user tries to use `ant-dracula-theme` instead of the new `dracula-theme` attribute name, since the latter only changed in nixpkgs-unstable.

This occurred due to an error made during a merge conflict resolve: https://github.com/nixos/nixpkgs/commit/cda9f4ca0c7fcb300eda46c589f906130afdf895#diff-29ed0f5fda84c91253503c1664d60a194a324e29518d472adf846f30b8db52e3R739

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108826
base-commit: 0cfd08f4881bbfdaa57e68835b923d4290588d98
