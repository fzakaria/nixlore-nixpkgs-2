From: "MetalNeo" <MetalNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: librewolf-wayland is not building after most recent unstable package refresh
Date: Tue, 10 May 2022 23:33:10 +0000
Message-ID: <172415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172415
X-GitHub-Login: MetalNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. upgrade `librewolf-wayland`using `sudo nixos-rebuild switch --upgrade`with package in configuration.nix

### Build log
```
error: builder for '/nix/store/jnr69pl8m1b7a2sgf1lxr3wmydn4ivn1-librewolf-100.0-2.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/7l5l1pdxn9995f5nlmy5cl16b9i5a2vp-system-path.drv' failed to build
copying path '/nix/store/1v5vpif2l238whsl30x6ijwlchfzfy06-gnome-session-42.0' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/i07rsq4v619x0rq5bsn0pvwx5hgl57wh-nixos-system-nixos-22.05pre376328.2a3aac479ca.drv' failed to build

```
### Additional context
Using unstable package listings

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/hk2mydhxsxbw7xalwa4s0dyk0c6gmgkf-bash-interactive-5.1-p16-dev
copying path '/nix/store/hk2mydhxsxbw7xalwa4s0dyk0c6gmgkf-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.5-zen1, NixOS, 22.05 (Quokka), 22.05pre375061.c777cdf5c56`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixos"`
 - channels(metalneo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172415
