From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python39Packages.jupyterlab fails to build under channel nixos 22.05
Date: Sat, 16 Jul 2022 17:11:57 +0000
Message-ID: <181748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181748
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Please help, I don't understand that a package won't build under the current stable nixos channel

### Steps To Reproduce
Steps to reproduce the behavior:
1. try to install `python39Packages.jupyterlab`
2. it will fail with some error described here https://discourse.nixos.org/t/nixos-22-05-upgrade-fails-with-jupyter-server-and-permissionerror-errno-13-permission-denied-homeless-shelter/20376

### Expected behavior
Every package on a stable nixos channel should have been tested to build under nixos.

### Screenshots
please see the issue
https://discourse.nixos.org/t/nixos-22-05-upgrade-fails-with-jupyter-server-and-permissionerror-errno-13-permission-denied-homeless-shelter/20376

### Additional context
Can someone explain why this was not tested to build properly?

### Notify maintainers
@zimbatm @costrouc

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
/nix/store/9m5k22zdy4s1yh003ma0igqmmrvncww1-bash-interactive-5.1-p16-dev
copying path '/nix/store/9m5k22zdy4s1yh003ma0igqmmrvncww1-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
- system: `"x86_64-linux"`
- host os: `Linux 5.17.5, NixOS, 22.05 (Quokka), 22.05.1711.c06d5fa9c60`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.8.1`
- channels(root): `"nixos-22.05, nixos-unstable"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181748
