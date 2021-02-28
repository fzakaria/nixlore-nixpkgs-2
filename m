From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wine{Unstable,Staging}: 6.2 -> 6.3
Date: Sun, 28 Feb 2021 11:33:29 +0000
Message-ID: <114645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114645
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upstream update.

###### Things done

`nixpkgs-review` is always a bit unstable for me, but I built staging and unstable and used staging to run my usual Windows applications - no problems there.

```
$ nix-shell -p nixpkgs-review --run "nixpkgs-review rev wine-6.3"
[...]
11 packages updated:
lutris lutris lutris-original pipelight winePackages.unstable (6.2 → 6.3) wineUnstable (6.2 → 6.3) winePackages.staging (6.2-staging → 6.3-staging) wineStaging (6.2-staging → 6.3-staging) wine-staging (6.2-staging → 6.3-staging) wineWowPackages.unstable (6.2 → 6.3) wineWowPackages.staging (6.2-staging → 6.3-staging)
[...]
9 packages built:
lutris lutris-free lutris-unwrapped pipelight wineStaging winePackages.staging wineUnstable wineWowPackages.staging wineWowPackages.unstable
```

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114645
base-commit: d0328678e91b1bb89d6a184c63bc3f21f81dbfe2
