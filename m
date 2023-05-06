From: "TheSirC" <TheSirC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spacenav module does not work in Blender
Date: Sat, 06 May 2023 08:50:50 +0000
Message-ID: <230295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230295
X-GitHub-Login: TheSirC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
With the spacenavd module active, the 3D mouse is not working.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `hardware.spacenavd.enable = true`
2. Open Blender
3. The 3D Mouse is not working

### Expected behavior
With the module is active, the mouse should be detected and working in Blender

### Additional context
If you start the binary `spacenavd` with `sudo` seems to be enough for Blender to be enough for it to work.

When the blender binary detects the mouse the first line is
`sh: line 1: lsusb : command not found` weirdly

### Notify maintainers
@Sohalt

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.15, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - channels(root): `"nix-ld, nixos"`
 - channels(sirc): `""`
 - nixpkgs: `/nix/store/vnymyf1cja5h41zlg9bxg6a9sq5chgs5-nixos-unstable-2023-03-06`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230295
