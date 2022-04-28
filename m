From: "ilpianista" <ilpianista@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] 3llo: 0.3.0 -> 1.3.1
Date: Thu, 28 Apr 2022 12:09:32 +0000
Message-ID: <170771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170771
X-GitHub-Login: ilpianista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

```
v1.3.1

    Require Ruby version 3

v1.3.0

    Support Ruby version 3
    Fix comment listing (#86)

v1.2.0

    Support running multiple commands with --init switch (#83)
    Include current board name to status line (#77)
    Introduce card add-label command (#74)
    Support multiline card description (#72)

v1.1.0

    Introduce "list add" command.
    Introduce "board add" command.
    Introduce label related command.
    Support exiting with Ctrl+D.

v1.0.0

    Support using shortcuts to access entities.
    Introduce --config switch.
    Introduce --init switch.
    Introduce --configure switch.
    Deprecate using environment variables for configuration.
    Improve performance of several commands.
    Support checklist related commands.
    Support Ruby 2.5+.
    Introduce card edit command.
    Improve command auto completion.
```

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170771
base-commit: 6ff202cb7be0c92c81b4db0f4b7b8c8e969e8001
