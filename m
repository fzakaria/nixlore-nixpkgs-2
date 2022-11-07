From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hledger_1_27_1 doesn't build
Date: Mon, 07 Nov 2022 09:39:01 +0000
Message-ID: <200000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200000
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build hledger_1_27_1

### Build log

You get a failure because hledger depends on hledger_lib which should be in version 1_27_1. There is a hledger_lib_1_27_1 that hledger_1_27_1 should depend on.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@sternenseemann @cdepillabout

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
querying info about '/nix/store/m142rmlj114xwgwgf6k2gvvm33zxkbia-nix-info' on 'https://cache.nixos.org'...
downloading 'https://cache.nixos.org/m142rmlj114xwgwgf6k2gvvm33zxkbia.narinfo'...
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/m142rmlj114xwgwgf6k2gvvm33zxkbia-nix-info
copying path '/nix/store/m142rmlj114xwgwgf6k2gvvm33zxkbia-nix-info' from 'https://cache.nixos.org'...
downloading 'https://cache.nixos.org/nar/1xiaxp2dk3zs0418sc8k1fmsy3lzk26xwmcsknb62145nrgj8dgn.nar.xz'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.5-200.fc36.x86_64, Fedora Linux, 36 (Workstation Edition), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `""`
 - nixpkgs: `/home/cassou/Documents/projects/nix-system/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200000
