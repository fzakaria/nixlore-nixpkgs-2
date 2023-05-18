From: "mohnishkodnani" <mohnishkodnani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lldb_16 errors with ModuleNotFoundError: No module named 'lldb'
Date: Thu, 18 May 2023 19:18:02 +0000
Message-ID: <232689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232689
X-GitHub-Login: mohnishkodnani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am using a nix flake to install some build tools and lldb_16 is one of them. When I try to run the installed program I get the error.
```
ModuleNotFoundError: No module named 'lldb'
```
Full output
```
❯ lldb -version
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'lldb'
lldb version 16.0.1
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. ❯ nix-shell -p lldb_16 --run "lldb -version"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'lldb'
lldb version 16.0.1

### Expected behavior
No error for ModuleNotFoundError and just print the version info.

### Screenshots

### Additional context

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.11 MiB unpacked):
  /nix/store/l35qi8ycgi26b62wzxzpfgm1i7a6za0s-nix-info
  /nix/store/xrphcgmpj5kvh8gp2ni6vqlq07fpvl8j-DarwinTools-1
copying path '/nix/store/xrphcgmpj5kvh8gp2ni6vqlq07fpvl8j-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/l35qi8ycgi26b62wzxzpfgm1i7a6za0s-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.4.0, macOS 13.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/5v36rw1pmah970dyb7xgh7xd9pvxln05-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232689
