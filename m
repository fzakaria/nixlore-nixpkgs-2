From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] azure-cli: 2.16.0 -> 2.17.0, bump azure python packages
Date: Wed, 30 Dec 2020 22:35:03 +0000
Message-ID: <107996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107996
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
closes: #107905

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
https://github.com/NixOS/nixpkgs/pull/107996

13 packages built:
azure-cli python37Packages.azure-mgmt-cdn python37Packages.azure-mgmt-databoxedge python37Packages.azure-mgmt-loganalytics python37Packages.azure-mgmt-recoveryservices python37Packages.azure-synapse-artifacts python37Packages.azure-synapse-spark python38Packages.azure-mgmt-cdn python38Packages.azure-mgmt-databoxedge python38Packages.azure-mgmt-loganalytics python38Packages.azure-mgmt-recoveryservices python38Packages.azure-synapse-artifacts python38Packages.azure-synapse-spark
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107996
base-commit: 12c1a810a2d202b5a095cfed28e39f4c6ef42cea
