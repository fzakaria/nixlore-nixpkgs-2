From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] python3Packages.azure*: bump
Date: Wed, 02 Sep 2020 20:57:49 +0000
Message-ID: <96974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96974
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
noticed they were out of date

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
https://github.com/NixOS/nixpkgs/pull/96974
22 packages built:
azure-cli python27Packages.azure-mgmt-containerservice python27Packages.azure-mgmt-reservations python27Packages.azure-mgmt-storage python37Packages.azure-mgmt-appconfiguration python37Packages.azure-mgmt-containerservice python37Packages.azure-mgmt-keyvault python37Packages.azure-mgmt-reservations python37Packages.azure-mgmt-storage python37Packages.azure-mgmt-synapse python37Packages.azure-multiapi-storage python37Packages.azure-synapse-accesscontrol python37Packages.azure-synapse-spark python38Packages.azure-mgmt-appconfiguration python38Packages.azure-mgmt-containerservice python38Packages.azure-mgmt-keyvault python38Packages.azure-mgmt-reservations python38Packages.azure-mgmt-storage python38Packages.azure-mgmt-synapse python38Packages.azure-multiapi-storage python38Packages.azure-synapse-accesscontrol python38Packages.azure-synapse-spark
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96974
base-commit: 9c6f11f89decaf93f2910515a93a80d494a176b6
