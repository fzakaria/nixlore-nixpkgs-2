From: "Eken-beep" <Eken-beep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fish.nix
Date: Sun, 26 Feb 2023 14:44:10 +0000
Message-ID: <218451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218451
X-GitHub-Login: Eken-beep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build fish.nix

### Build log

```
error: attribute 'name' missing

       at /nix/store/c98l2kchjhranrv7l767j85zkzg2ng80-source/nixos/modules/programs/fish.nix:262:16:

          261|           generateCompletions = package: pkgs.runCommand
          262|             "${package.name}_fish-completions"
             |                ^
          263|             (
```

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/12ggzdhpfrgjgxr31dnyh101a6zzbsxk-nix-info
copying path '/nix/store/12ggzdhpfrgjgxr31dnyh101a6zzbsxk-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0, NixOS, 23.05 (Stoat), 23.05.20230222.988cc95`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(edvin): `"nixpkgs"`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/home/edvin/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218451
