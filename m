From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.python-telegram-bot
Date: Tue, 08 Aug 2023 16:53:29 +0000
Message-ID: <247967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247967
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `python3Packages.python-telegram-bot` from `nixos-unstable-small`

### Build log

https://gist.github.com/surfaceflinger/8a97d395fa7c677ba02135955b608c7f

### Additional context

I guess [httpx](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/httpx/default.nix) is too new? :)

### Notify maintainers

@veprbl @pingiun

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.42-hardened1, NixOS, 23.11 (Tapir), 23.11.20230805.b109c7f`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247967
