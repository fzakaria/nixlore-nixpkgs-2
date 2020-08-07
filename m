From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jupyterhub, jupyter-telemetry: 1.0.0 -> 1.1.0, init at 0.1.0
Date: Fri, 07 Aug 2020 13:38:54 +0000
Message-ID: <94866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94866
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolve issue with jupyterhub 1.0.0 through upgrade, requires jupyter-telemetry as a dependency

###### Motivation for this change

Experienced an issue with JupyterHub 1.0.0 which is resolved by upgrading to 1.1.0. During the upgrade, determined that jupyter-telemetry is a build dependency.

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

###### Unsure how to proceed (errors seem unrelated to change)

- Command `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` fails with Python XML related error
- Command `nix path-info -S` errors out

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94866
base-commit: 4364ff933ebec0ef856912b182f4f9272aa7f98f
