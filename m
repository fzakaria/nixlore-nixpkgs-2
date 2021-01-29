From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] boundary: init at 0.1.4
Date: Fri, 29 Jan 2021 11:33:09 +0000
Message-ID: <111151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111151
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

~Draft until some questions are answered on the HashiCorp Discuss~ Desktop electron edition is still in-progress :+1:

Init boundary at `0.1.4`

https://boundaryproject.io
https://github.com/hashicorp/boundary
(UI https://github.com/hashicorp/boundary-ui)

Ran the dev server, haven't tried ssh-ing using it as my nixos config is a bit broken so I can't easily change firewall rules.

I tried building from source but it's one of those JS/Node built UI + Go deals and it'll only get more complicated once its released with the CLI + the desktop electron version.
The influxdb2 derivation helped but it's still in progress.

It is *possible* to build the CLI without the UI bundle but I'm 99% sure that's an unintended usecase :sweat_smile:

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS (x86_64)
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111151
base-commit: 3151fd59e73347be946b39bad3c4db2c9a1cf4bb
