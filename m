From: "starquake" <starquake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains-toolbox: fails to start, appimage-exec.sh -w jetbrains-toolbox-extracted not such file or directory
Date: Mon, 22 May 2023 16:20:54 +0000
Message-ID: <233446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233446
X-GitHub-Login: starquake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
jetbrains-toolbox: fails to start
```console
[nix-shell:~/]$ jetbrains-toolbox

/nix/store/4s2bb3m6904nxd7l188bva1hdnpnq1qi-jetbrains-toolbox-1.28.1.15219-init: line 19: /home/starquake/Development/nixos-configuration/appimage-exec.sh -w /nix/store/qx9098ximvzqks5nr4z5i6raa24jvl7z-jetbrains-toolbox-extracted --: No such file or directory
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p jetbrains-toolbox`
2. run `jetbrains-toolbox`

### Expected behavior
Jetbrains Toolbox window should show up

### Additional context
Recent install of NixOS. Upgraded to unstable. Trying to install jetbrains toolbox I get this error.

If there is anything else I can do, please let me know!

### Notify maintainers
@AnatolyPopov 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
starquake@animal:~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.29, NixOS, 23.05 (Stoat), 23.05pre486734.50a183182d7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(starquake): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233446
