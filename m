From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] home-assistant: 2021.1.5 -> 2021.2.0
Date: Wed, 03 Feb 2021 17:58:51 +0000
Message-ID: <111785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111785
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New upstream release.
https://www.home-assistant.io/blog/2021/02/03/release-20212/

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
           Outdated dependencies           
┏━━━━━━━━━━━━━━━━━━━━━┳━━━━━━━━━┳━━━━━━━━━┓
┃ Package             ┃ Current ┃ Wanted  ┃
┡━━━━━━━━━━━━━━━━━━━━━╇━━━━━━━━━╇━━━━━━━━━┩
│ holidays            │ 0.10.3  │ 0.10.4  │
│ linode-api          │ 4.1.8b1 │ 4.1.9b1 │
│ pillow              │ 8.0.1   │ 8.1.0   │
│ plexapi             │ 4.1.2   │ 4.3.1   │
│ plexauth            │ 0.0.5   │ 0.0.6   │
│ py-cpuinfo          │ 5.0.0   │ 7.0.0   │
│ python-tado         │ 0.9.0   │ 0.10.0  │
│ python-telegram-bot │ 13.0    │ 13.1    │
│ sentry-sdk          │ 0.19.4  │ 0.19.5  │
│ sqlalchemy          │ 1.3.20  │ 1.3.22  │
│ volkszaehler        │ 0.2.0   │ 0.2.1   │
└─────────────────────┴─────────┴─────────┘
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111785
base-commit: 05fbc82771a0a63473cbd22cdc2367f393ad00f4
