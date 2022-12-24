From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ax25-tools: init at 0.0.10-rc5
Date: Sat, 24 Dec 2022 16:08:53 +0000
Message-ID: <207585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207585
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Non-GUI tools used to configure an AX.25 enabled computer. With the recent additional of ax25lib to nixpkgs (#205376) we can now add more ham radio tools that depend on that library. `ax25-tools` allows you to configure things like tncs (modems) via provided binaries like `kissparms` or make connections to packet radio packet nodes via `ax25call` (another provided binary).

It includes several binaries that are key to using ax.25 from the commandline. Ill include the list here for context:
```
~$ result/bin/
ax25_call
ax25d
axctl
axgetput
axparms
axspawn
axwrapper
beacon
bget
bpqparms
bput
dmascc_cfg
kissattach
kissnetd
kissparms
m6pack
mcs2h
mheard
mheardd
mkiss
net2kiss
netrom_call
netromd
nodesave
nrattach
nrparms
nrsdrv
rip98d
rose_call
rsattach
rsdwnlnk
rsmemsiz
rsparms
rsuplnk
rsusers.sh
rxecho
sethdlc
smmixer
spattach
tcp_call
ttylinkd
yamcfg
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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/207585
base-commit: b5f421490b17f4c0c6b6f723b2c38ed3304ca8c2
