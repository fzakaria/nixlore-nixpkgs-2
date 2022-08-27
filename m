From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cryptsetup 2.4.3 -> 2.5.0 update breaks builds of fido2luks
Date: Sat, 27 Aug 2022 18:44:31 +0000
Message-ID: <188524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188524
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build fido2luks using a version of nixpkgs with commit ad0cd6e56a9a469edfbc77242b0bac8783e8e9b4 merged.

### Build log
https://gist.github.com/ehllie/027f0280eec139172ce1f6d7fe579105

### Notify maintainers
@prusnak
@mmahut  
@danc86

### Metadata
```console
~/Code/nixpkgs on  ad0cd6e56a9 [?] took 2s 
[I] ➜ nix-shell -p nix-info --run "nix-info -m"                 
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.11 (Raccoon), 22.11.20220816.762b003`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188524
