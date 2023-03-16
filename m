From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python-telegram-bot 20.1
Date: Thu, 16 Mar 2023 11:09:18 +0000
Message-ID: <221474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221474
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. try to build python310Packages.python-telegram-bot or python311Packages.python-telegram-bot 

### Build log

https://gist.github.com/surfaceflinger/b33c0c16664ba5de49bae98ad8322a2a

### Additional context

I'm using this package here, not sure if this can cause problems, especially when it was working fine for past few months. https://github.com/surfaceflinger/xkomhotshot/blob/master/nix/package.nix

### Notify maintainers

@veprbl @pingiun

@mweinelt (not maintainer but I've noticed that you have updated both python-telegram-bot and httpx recently :))

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.19, NixOS, 23.05 (Stoat), 23.05.20230314.7067edc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

Metadata is outdated because it happens while I'm doing a NixOS rebuild from latest nixos-unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221474
