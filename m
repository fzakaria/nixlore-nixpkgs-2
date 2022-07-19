From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] perlPackages: update Mojolicious, Minion and related perlPackages
Date: Tue, 19 Jul 2022 13:30:05 +0000
Message-ID: <182093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182093
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR updates Mojolicious, Minion and related perlPackages:

- perlPackages.DBDMariaDB: 1.21 -> 1.22
- perlPackages.SQLAbstractLimit: 0.142 -> 0.143
- perlPackages.MojoIOLoopForkCall: 0.20 -> 0.21
- perlPackages.MojoRedis: 3.25 -> 3.29
- perlPackages.MojoUserAgentCached: 1.16 -> 1.19
- perlPackages.OpenAPIClient: 1.00 -> 1.04
- perlPackages.YAMLLibYAML: 0.82 -> 0.83
- perlPackages.SQLAbstract: 1.87 -> 2.000001
- perlPackages.SQLAbstractPg: init at 1.0
- perlPackages.MinionBackendmysql: 0.21 -> 1.000
- perlPackages.MinionBackendSQLite: 5.0.4 -> 5.0.6
- perlPackages.Minion: 10.14 -> 10.25
- perlPackages.MojoliciousPluginOpenAPI: 4.02 -> 5.05
- perlPackages.JSONValidator: 4.16 -> 5.08
- perlPackages.MojoPg: 4.22 -> 4.27
- perlPackages.Mojomysql: 1.20 -> 1.25
- perlPackages.MojoliciousPluginSyslog: 0.05 -> 0.06
- perlPackages.Mojolicious: 9.19 -> 9.26

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182093
base-commit: d57f20b903c801b9325aea6279a4d61d19368fb0
