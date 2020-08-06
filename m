From: "max-wittig" <max-wittig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitlab-runner: 13.2.0 -> 13.2.2
Date: Thu, 06 Aug 2020 20:17:34 +0000
Message-ID: <94818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94818
X-GitHub-Login: max-wittig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Security fix
https://gitlab.com/gitlab-org/gitlab-runner/-/commit/a998cacdcee3e1b21cbb23526f5e7da54e53e047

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
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

/cc @bachp @zimbatm @globin @dlouzan

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94818
base-commit: cab546b13806d351f44c75c4cb73eec625582b38
