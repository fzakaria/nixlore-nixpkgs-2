From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] freeswitch: Disable advertisement banners
Date: Fri, 05 Jun 2020 16:43:20 +0000
Message-ID: <89552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89552
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are banners about a conference nobody cares about. They just spam
the journal without being interesting to anyone.

###### Motivation for this change

This is from my journal:
```
freeswitch[891]: .=======================================================================================================.
freeswitch[891]: |       _                            _    ____ _             ____                                       |
freeswitch[891]: |      / \   _ __  _ __  _   _  __ _| |  / ___| |_   _  ___ / ___|___  _ __                             |
freeswitch[891]: |     / _ \ | '_ \| '_ \| | | |/ _` | | | |   | | | | |/ _ \ |   / _ \| '_ \                            |
freeswitch[891]: |    / ___ \| | | | | | | |_| | (_| | | | |___| | |_| |  __/ |__| (_) | | | |                           |
freeswitch[891]: |   /_/   \_\_| |_|_| |_|\__,_|\__,_|_|  \____|_|\__,_|\___|\____\___/|_| |_|                           |
freeswitch[891]: |                                                                                                       |
freeswitch[891]: |    ____ _____ ____    ____             __                                                             |
freeswitch[891]: |   |  _ \_   _/ ___|  / ___|___  _ __  / _| ___ _ __ ___ _ __   ___ ___                                |
freeswitch[891]: |   | |_) || || |     | |   / _ \| '_ \| |_ / _ \ '__/ _ \ '_ \ / __/ _ \                               |
freeswitch[891]: |   |  _ < | || |___  | |__| (_) | | | |  _|  __/ | |  __/ | | | (_|  __/                               |
freeswitch[891]: |   |_| \_\|_| \____|  \____\___/|_| |_|_|  \___|_|  \___|_| |_|\___\___|                               |
freeswitch[891]: |                                                                                                       |
freeswitch[891]: |     ____ _             ____                                                                           |
freeswitch[891]: |    / ___| |_   _  ___ / ___|___  _ __         ___ ___  _ __ ___                                       |
freeswitch[891]: |   | |   | | | | |/ _ \ |   / _ \| '_ \       / __/ _ \| '_ ` _ \                                      |
freeswitch[891]: |   | |___| | |_| |  __/ |__| (_) | | | |  _  | (_| (_) | | | | | |                                     |
freeswitch[891]: |    \____|_|\__,_|\___|\____\___/|_| |_| (_)  \___\___/|_| |_| |_|                                     |
freeswitch[891]: |                                                                                                       |
freeswitch[891]: .=======================================================================================================.
```
This also appears every time I run `fs_cli`.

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
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @misuzu
@GrahamcOfBorg build freeswitch

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89552
base-commit: 5f0bd4d70f18b3499005eb61a34acb98c9b05756
