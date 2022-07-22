From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kmymoney fails to build
Date: Fri, 22 Jul 2022 19:51:16 +0000
Message-ID: <182499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182499
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `$ nix-build '<nixpkgs>' -A kmymoney`

### Build log
https://gist.github.com/aidalgol/f19c931b1f46e9f957c39a7a555f953b
(Errors on lines [6327](https://gist.github.com/aidalgol/f19c931b1f46e9f957c39a7a555f953b#file-gistfile1-txt-L6327=) and [6331](https://gist.github.com/aidalgol/f19c931b1f46e9f957c39a7a555f953b#file-gistfile1-txt-L6327=))

### Notify maintainers

No maintainers listed.  @roberth last modified this package a year ago.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/qx63l5swii7wll35xfgj7jqhycf9iy19-bash-interactive-5.1-p16-dev
copying path '/nix/store/qx63l5swii7wll35xfgj7jqhycf9iy19-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.53, NixOS, 22.05 (Quokka), 22.05.20220714.c06d5fa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(aidan): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182499
