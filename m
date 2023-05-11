From: "remi-gelinas" <remi-gelinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wezterm
Date: Thu, 11 May 2023 13:25:17 +0000
Message-ID: <231291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231291
X-GitHub-Login: remi-gelinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Build `wezterm` for `x86_64-darwin`, on MacOS Ventura (13.3.x)

### Build log

https://gist.github.com/remi-gelinas/fd07dce3a836a7c87f41b1a062350d9e

### Additional context

Tested builds on both a `x86_64-darwin` `hostSystem` and an `aarch64-darwin` `hostSystem` and got the same error. Metadata was obtained on an `aarch64-darwin` machine compiling for both architectures, as x86 Darwin can be compiled for on Apple Silicon.

### Notify maintainers

@SuperSandro2000 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.4.0, macOS 13.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(user): `""`
 - nixpkgs: `/nix/store/00d5ysz5ws1xpfv229m9ml6in7qlkz1b-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231291
