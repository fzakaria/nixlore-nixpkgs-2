From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pyro-ppl: remove due to prolonged breakage
Date: Thu, 13 Aug 2020 16:18:52 +0000
Message-ID: <95350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95350
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Was marked broken in oct 2019

#95265

cc @teh

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
$ nix-env -f /home/jon/.cache/nixpkgs-review/pr-95350/nixpkgs -qaP --xml --out-path --show-trace --meta
2 packages removed:
python3.7-pyro-ppl (†1.3.1) python3.8-pyro-ppl (†1.3.1)

Nothing changed
https://github.com/NixOS/nixpkgs/pull/95350
$ nix-shell /home/jon/.cache/nixpkgs-review/pr-95350/shell.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95350
base-commit: 4451f9b68f317de33f3e2f2e0dec7d8cd9ed2990
