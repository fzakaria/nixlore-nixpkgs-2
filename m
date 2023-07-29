From: "theotheroracle" <theotheroracle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: touchpad does not work in latest unstable
Date: Sat, 29 Jul 2023 16:25:12 +0000
Message-ID: <246069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246069
X-GitHub-Login: theotheroracle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

as of july 29 16:20, the latest packages from nixos unstable break the touchpad

### Steps To Reproduce
Steps to reproduce the behavior:
1. have a `187c:0524 Alienware Corporation M17` ( from lsusb )
2. upgrade nixos to latest version

### Expected behavior
funcational touchpad

### Additional context
touchpad did not show up in libinput list-devices under the latest version, but under current version ( unsure how to check ) it does who up as 
```
Device:           SynPS/2 Synaptics TouchPad
Kernel:           /dev/input/event18
```

### Notify maintainers

unsure who to ping, hopefully this is ok :
@codyopel

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[I] hive@uranus : ~ ඞ
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.41, NixOS, 23.11 (Tapir), 23.11pre508595.2a9d660ff0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(hive): `""`
 - channels(root): `"home-manager-23.05.tar.gz, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246069
