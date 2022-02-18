From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: radare2 broken on aarch64-darwin
Date: Fri, 18 Feb 2022 07:55:25 +0000
Message-ID: <160580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160580
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to run radare2 capstone is missing:
```console
~ ❯ r2
dyld: Library not loaded: libcapstone.4.dylib
  Referenced from: /nix/store/976f14mqndvg7iz3fsb5fmvvp2zwb17x-radare2-5.5.4/lib/libr_anal.dylib
  Reason: image not found
zsh: abort      r2
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell "nixpkgs#radare2"`
2. r2

### Expected behavior
radare2 should run

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

### Notify maintainers

@makefu @Mic92 @arkivm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.6.0, macOS 11.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(matthew): `"darwin, home-manager, nixpkgs-21.11pre330079.bf346b557b7"`
 - channels(root): `"home-manager, nixpkgs-21.11pre328902.2606cb0fc24"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160580
