From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] python3Packages.azure*: bump
Date: Sat, 15 Aug 2020 19:25:58 +0000
Message-ID: <95528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95528
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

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
https://github.com/NixOS/nixpkgs/pull/95528
51 packages built:
azure-cli python27Packages.azure-datalake-store python27Packages.azure-mgmt-authorization python27Packages.azure-mgmt-cdn python27Packages.azure-mgmt-compute python27Packages.azure-mgmt-cosmosdb python27Packages.azure-mgmt-datafactory python27Packages.azure-mgmt-resource python27Packages.azure-mgmt-servicefabric python27Packages.azure-mgmt-sql python37Packages.azure-core python37Packages.azure-datalake-store python37Packages.azure-identity python37Packages.azure-keyvault python37Packages.azure-keyvault-certificates python37Packages.azure-keyvault-keys python37Packages.azure-keyvault-secrets python37Packages.azure-mgmt-authorization python37Packages.azure-mgmt-cdn python37Packages.azure-mgmt-compute python37Packages.azure-mgmt-core python37Packages.azure-mgmt-cosmosdb python37Packages.azure-mgmt-datafactory python37Packages.azure-mgmt-hdinsight python37Packages.azure-mgmt-kusto python37Packages.azure-mgmt-netapp python37Packages.azure-mgmt-resource python37Packages.azure-mgmt-servicefabric python37Packages.azure-mgmt-sql python37Packages.azure-multiapi-storage python37Packages.azure-storage-file-share python38Packages.azure-core python38Packages.azure-datalake-store python38Packages.azure-keyvault python38Packages.azure-keyvault-certificates python38Packages.azure-keyvault-keys python38Packages.azure-keyvault-secrets python38Packages.azure-mgmt-authorization python38Packages.azure-mgmt-cdn python38Packages.azure-mgmt-compute python38Packages.azure-mgmt-core python38Packages.azure-mgmt-cosmosdb python38Packages.azure-mgmt-datafactory python38Packages.azure-mgmt-hdinsight python38Packages.azure-mgmt-kusto python38Packages.azure-mgmt-netapp python38Packages.azure-mgmt-resource python38Packages.azure-mgmt-servicefabric python38Packages.azure-mgmt-sql python38Packages.azure-multiapi-storage python38Packages.azure-storage-file-share
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95528
base-commit: b7be00ad5ed0cdbba73fa7fd7fadcb842831f137
