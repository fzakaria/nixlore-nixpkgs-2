From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python35: remove
Date: Thu, 13 Aug 2020 04:58:28 +0000
Message-ID: <95305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95305
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
It's EOL soon, and should be removed before 20.09

closes: #95272

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
$ nix-env -f /home/jon/.cache/nixpkgs-review/pr-95305/nixpkgs -qaP --xml --out-path --show-trace --meta
2 packages removed:
python3 (†3.5.9) python3 (†3.5.9)

Nothing changed
https://github.com/NixOS/nixpkgs/pull/95305
$ nix-shell /home/jon/.cache/nixpkgs-review/pr-95305/shell.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95305
base-commit: aa7c73344fe144c218e3f211d3a574189d6bcea2
