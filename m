From: "aquifolly" <aquifolly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: srb2 assets outdated
Date: Sun, 27 Nov 2022 10:42:23 +0000
Message-ID: <203224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203224
X-GitHub-Login: aquifolly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The srb2 assets are outdated.

### Steps To Reproduce
Steps to reproduce the behaviour:
1. Launch the game or run the `playintro` command while in game

### Expected behaviour
[The Sonic Team Jr splash screen should appear](https://cdn.discordapp.com/attachments/796954415591981116/1046362316444278875/SRB2_v2.2.10_2022-11-27_14-49-44.mp4)

### Observed behaviour
[the graphics that are supposed to be shown are replaced with a white question mark](https://cdn.discordapp.com/attachments/796954415591981116/1046368788754464828/Screencast_from_2022-11-27_09-50-16.webm)

### Additional context
The [current repo](https://github.com/mazmazz/SRB2) that the assets are being downloaded from hasn't been updated since 2020

### Notify maintainers
@zeratax 

### Metadata
```console
[pinkcreeper100@pc100:~]$ nix-shell -p nix-info --run "nix-info -m"
these 3 paths will be fetched (0.63 MiB download, 9.25 MiB unpacked):
  /nix/store/25nm17pd42qmyczrkh80ya2hh9jvgp0g-gnumake-4.3
  /nix/store/48mnkga4kh84xyiqwzx8v7iv090i7z66-stdenv-linux
  /nix/store/dxz4jr6gj2day09ribxiai0406p64nm0-file-5.43
copying path '/nix/store/dxz4jr6gj2day09ribxiai0406p64nm0-file-5.43' from 'https://cache.nixos.org'...
copying path '/nix/store/25nm17pd42qmyczrkh80ya2hh9jvgp0g-gnumake-4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/48mnkga4kh84xyiqwzx8v7iv090i7z66-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.9, SnowflakeOS, 23.05 (Stoat), 23.05.20221122.2788904`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203224
