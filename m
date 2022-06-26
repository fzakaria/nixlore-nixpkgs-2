From: "JalilArfaoui" <JalilArfaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xmind: failed to build
Date: Sun, 26 Jun 2022 14:18:12 +0000
Message-ID: <179193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179193
X-GitHub-Login: JalilArfaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-env -i xmind 
or
1. add xmind to nixos config

### Build log

https://gist.github.com/JalilArfaoui/068bb952355c89f2688686926fcdae27

### Notify maintainers
@michalrus 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 ~  nix-shell -p nix-info --run "nix-info -m"        dim. 26 juin 2022 16:17:18
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/9m5k22zdy4s1yh003ma0igqmmrvncww1-bash-interactive-5.1-p16-dev
copying path '/nix/store/9m5k22zdy4s1yh003ma0igqmmrvncww1-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.866.1f8d88087a3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05, nixos-unstable, release-22.05.tar.gz-22.05.tar.gz"`
 - channels(jalil): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179193
