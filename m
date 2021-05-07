From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Patch arrow version
Date: Fri, 07 May 2021 21:08:50 +0000
Message-ID: <122105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122105
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
For ZHF: #122042 I noticed that it can't find arrow 0.17.0 and it looks like in [this change](https://github.com/NixOS/nixpkgs/commit/66ebf2b76d42885ca0cf57f66319df2948c91b59#diff-5d2214d585ec8b549f1bd00d407779465a755db49308f5ca7145c8999a34dca2) arrow 0.17.0 was removed and replaced with arrow 1. There is a separate `arrow_1` package so I do wonder if it's not better to revert the 0.17 -> 1 change but anyway, this should fix this one case.

###### Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/122105
base-commit: fb1969806ff7c9a1b0b48e43b8561e6e7cf31fa1
