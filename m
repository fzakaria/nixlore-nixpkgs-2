From: "braunse" <braunse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rmlint: Use Python3 sphinx for docs
Date: Thu, 29 Oct 2020 11:10:39 +0000
Message-ID: <102025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102025
X-GitHub-Login: braunse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eliminates a python2 dependency.

###### Motivation for this change

Using python3 sphinx gets rid of a python2 dependency, see #101964.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Closure size unchanged:
```
/nix/store/5m7lxqd2a9wivgard7r839fgylm1ak1w-rmlint-2.10.1          61062360
/nix/store/9jwrg48l450wmjipw7i6v4igr5ia9lbk-rmlint-2.10.1          61062360
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102025
base-commit: baca38fd3fa2f4be54a027486ea7483f80f72d35
