From: "kuwii" <kuwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error: unsupported locales detected
Date: Sun, 10 Jul 2022 06:53:13 +0000
Message-ID: <180935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180935
X-GitHub-Login: kuwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using systemd-boot, installing NixOS or updating system using `nixos-rebuild` will fail at `glibc-locales` with error

```
Error: unsupported locales detected:
en_US.utf8/UTF8
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Download this [unstable version NixOS image](https://releases.nixos.org/nixos/unstable/nixos-22.11pre389925.a5c867d9fe9).
2. Use installer to install NixOS.
  - Location: Asia/Shanghai
  - Partitions: Erase entire disk and enable swap
3. The installation process will fail with message described in the description.

### Expected behavior

Can install NixOS or update system.

### Screenshots

![Screenshot_20220710_144939](https://user-images.githubusercontent.com/10705175/178134420-26be67d9-abbc-424e-9d95-04be4a483083.png)

### Additional context

No

### Notify maintainers

Ping maintainers of `glibc-locales`.

@edolstra @Ma27 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.52, NixOS, 22.11 (Raccoon), 22.11pre389925.a5c867d9fe9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos-22.11pre389925.a5c867d9fe9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180935
