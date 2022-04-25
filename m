From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: enblend-enfuse fails to build on unstable
Date: Mon, 25 Apr 2022 08:47:54 +0000
Message-ID: <170227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170227
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since about a day or two this package no longer builds.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p enblend-enfuse`

### Expected behavior
It should build.

### Additional context

[enblend-enfuse.log](https://github.com/NixOS/nixpkgs/files/8552969/enblend-enfuse.log)


### Notify maintainers
N/A

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka), 22.05pre369988.1ffba9f2f68`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos-22.05pre372012.bc41b01dd7a"`
 - channels(victor): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170227
