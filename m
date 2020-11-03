From: "EuAndreh" <EuAndreh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Add md4c, pymd4c and mdpo packages
Date: Tue, 03 Nov 2020 21:15:06 +0000
Message-ID: <102668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102668
X-GitHub-Login: EuAndreh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add `mdpo` package.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Execution of binary tested with:
```
nix-shell -I nixpkgs=. -p md4c --run 'md2html -h'
nix-shell -I nixpkgs=. -p 'python3.withPackages (p: [ p.mdpo ])' --run 'md2po --help'
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102668
base-commit: 641f22e6e4b1ed8aa36d8632b269b7d8e18b5f05
