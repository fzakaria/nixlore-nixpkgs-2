From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode-extensions.ms-dotnettools.csharp: 1.23.16 -> 1.25.0
Date: Thu, 28 Jul 2022 16:23:51 +0000
Message-ID: <183385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183385
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

All combined changes from the following:
- [v1.23.17](https://github.com/OmniSharp/omnisharp-vscode/releases/tag/v1.23.17)
- [v1.24.0](https://github.com/OmniSharp/omnisharp-vscode/releases/tag/v1.24.0)
- [v1.24.1](https://github.com/OmniSharp/omnisharp-vscode/releases/tag/v1.24.1)
- [v1.24.2](https://github.com/OmniSharp/omnisharp-vscode/releases/tag/v1.24.2)
- [v1.24.3](https://github.com/OmniSharp/omnisharp-vscode/releases/tag/v1.24.3)
- [v1.24.4](https://github.com/OmniSharp/omnisharp-vscode/releases/tag/v1.24.4)
- [v1.25.0](https://github.com/OmniSharp/omnisharp-vscode/releases/tag/v1.25.0)

Notable changes:
- Extension no longer ships with Mono nor MSBuild so you'll need the .NET SDK installed on your system (at least .NET 6 as that's what OmniSharp uses)
- Extension vsix is now fetched from GitHub as vsassets.io was returning an outdated version for v1.25.0
- Binary dependencies are no longer fetched as they come bundled with the extension
- Support for ARM64 on Linux and Darwin was added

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/183385
base-commit: 9a87eeccf4921099f957bfebfea732e21f0041ee
