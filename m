From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] swayr: 0.16.1 -> 0.19.0
Date: Mon, 27 Jun 2022 10:28:26 +0000
Message-ID: <179320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179320
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://git.sr.ht/~tsdh/swayr/tree/swayr-0.19.0/item/swayr/NEWS.md

###### Things done

Update the patch and just build the swayr crate.

```
❯ nix-build -A swayr
/nix/store/by1m76qfclrki72nmm6x5gl2kbzywrlk-swayr-0.19.0

❯ ls -la /nix/store/by1m76qfclrki72nmm6x5gl2kbzywrlk-swayr-0.19.0/*/*
-r-xr-xr-x 2 root root  932224 Jan  1  1970 /nix/store/by1m76qfclrki72nmm6x5gl2kbzywrlk-swayr-0.19.0/bin/swayr
-r-xr-xr-x 2 root root 2911032 Jan  1  1970 /nix/store/by1m76qfclrki72nmm6x5gl2kbzywrlk-swayr-0.19.0/bin/swayrd

❯ /nix/store/by1m76qfclrki72nmm6x5gl2kbzywrlk-swayr-0.19.0/bin/swayr --version
swayr 0.19.0
```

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
GitHub: https://github.com/NixOS/nixpkgs/pull/179320
base-commit: 8ad20a50563e9c0a156d80cc41ebfbdd250aa04e
