From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Inkscape won't run, can't load libpoppler.
Date: Wed, 21 Dec 2022 15:59:26 +0000
Message-ID: <207117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207117
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Inkscape fails to run. the error message is

```
inkscape: error while loading shared libraries: libpoppler.so.125: cannot open shared object file: No such file or directory
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Include `inkscape` in `environment.systemPackages`.
2. `sudo nixos-rebuild switch --upgrade`
3. Launch inkscape.

### Expected behavior

Inkscape should launch OK.

### Screenshots

Not applicable.

### Additional context

I see [here](https://github.com/NixOS/nixpkgs/commit/3b3f77b1815388c6a320265ea4262dadb47914ed) that some libpoppler stuff was removed recently.

### Notify maintainers
@jtojnar 

### Metadata

```console
✦ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.82, NixOS, 23.05 (Stoat), 23.05pre435935.04f574a1c0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207117
