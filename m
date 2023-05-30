From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clover does not work on Radeon 7900XTX
Date: Tue, 30 May 2023 16:18:51 +0000
Message-ID: <235023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235023
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `hardware.opengl.extraPackages = [ pkgs.mesa.opencl ];`
2. run `clinfo`
3. `fatal error: cannot open file '/nix/store/fhb7dbbrh8vawq249yzknf08fxg0llfp-libclc-15.0.7/share/clc/gfx1100-amdgcn-mesa-mesa3d.bc': No such file or directory`

### Expected behavior
File exists and clinfo successfully builds its test OpenCL C program.

### Additional context
That directory *does* contain respective files for other amdgcn architectures.

### Notify maintainers

@primeos  @vcunat  @alyssais

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.4, NixOS, 23.11 (Tapir), 23.11pre488860.e10802309bf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235023
