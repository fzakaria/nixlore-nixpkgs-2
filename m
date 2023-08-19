From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pysideShiboken
Date: Sat, 19 Aug 2023 05:27:13 +0000
Message-ID: <250106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250106
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `python311Packages.pysideTools` or `python311Packages.pysideShiboken`

### Build log

https://gist.github.com/GetPsyched/867ff381a5fb2ff43ecd5dadcb961329

### Additional context

`pysideTools` breaks at build time (when put in `buildInputs`)

### Notify maintainers

@chaoflow (removed from maintainers)

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.42, NixOS, 23.11 (Tapir), 23.11.20230802.66aedfd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/vr3d056k1n1r8fmm9qkz3d1r4cj03bza-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250106
