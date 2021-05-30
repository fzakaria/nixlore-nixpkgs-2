From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] heisenbridge: unstable-2021-05-23 -> unstable-2021-05-29
Date: Sun, 30 May 2021 04:21:54 +0000
Message-ID: <124941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124941
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #124889 because it includes the changes from hifi/heisenbridge#78 which adds an entrypoint so that the executable works.

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
    ```
    sumner@coruscant /nix/store/07dxvixf7znkinrgdw53p137r9dajza3-python3.8-heisenbridge-unstable-2021-05-29 % ./bin/heisenbridge
    usage: python3.8 -m heisenbridge [-h] [-v] -c CONFIG [-l LISTEN_ADDRESS] [-p LISTEN_PORT] [-u UID] [-g GID] [-i]
                                     [--generate] [--reset] [-o OWNER]
                                     [homeserver]
    python3.8 -m heisenbridge: error: the following arguments are required: -c/--config
    ```
    (error is due to not having a config file, but the executable itself works)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124941
base-commit: b3498236fdb615a6fe30f8f96a88dfcf6f6e1c89
