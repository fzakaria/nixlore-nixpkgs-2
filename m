From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PowerShell doesn't build
Date: Wed, 15 Sep 2021 12:56:18 +0000
Message-ID: <138008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138008
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When powershell is in environment.systemPackages NixOS Unstable fails to build

### Steps To Reproduce
Steps to reproduce the behavior:
1. put powershell in systemPackages
2. sudo nixos-rebuild switch --upgrade-all --show-trace -j1

### Expected behavior
System should build and switch :)

### Screenshots

### Additional context
nixos-rebuild output: https://pastebin.com/YDRdCq5U
configuration.nix: https://pastebin.com/bEV85gWv

### Notify maintainers
@yrashk
@srgom

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
➜  ~ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/xq77wmzk8d306anyk9rsvl4i4h7ihchw-bash-interactive-4.4-p23-dev
copying path '/nix/store/xq77wmzk8d306anyk9rsvl4i4h7ihchw-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.13, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre314557.364b5555ee0"`
 - channels(lillecarl): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Haven't reported many broken things before, if any more information is needed I'll do my best to satisfy! 😄

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138008
