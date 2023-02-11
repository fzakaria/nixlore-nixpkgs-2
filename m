From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_perlPackages.URIdb:_0.19_=E2=86=92_0.20?=
Date: Sat, 11 Feb 2023 14:25:01 +0000
Message-ID: <215836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215836
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Apparently this is required by #211809 which builds, but fails to execute:
```bash
$ sqitch deploy --to prod
URI::db version 0.2 required--this is only version 0.19 at /nix/store/01ikhgg0xsr9jbiy2flmp71mia7ladw9-perl5.36.0-App-Sqitch-1.3.1/lib/perl5/site_perl/5.36.0/App/Sqitch
/Engine.pm line 12.
BEGIN failed--compilation aborted at /nix/store/01ikhgg0xsr9jbiy2flmp71mia7ladw9-perl5.36.0-App-Sqitch-1.3.1/lib/perl5/site_perl/5.36.0/App/Sqitch/Engine.pm line 12.
Compilation failed in require at /nix/store/01ikhgg0xsr9jbiy2flmp71mia7ladw9-perl5.36.0-App-Sqitch-1.3.1/lib/perl5/site_perl/5.36.0/App/Sqitch/Target.pm line 68.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215836
base-commit: 02f87a898cca9e2717aaaac2905845bb8f3a9462
