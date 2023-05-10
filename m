From: "isopropyletherperoxide" <isopropyletherperoxide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kega-fusion can't open ``libGL.so.1``
Date: Wed, 10 May 2023 07:28:52 +0000
Message-ID: <231028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231028
X-GitHub-Login: isopropyletherperoxide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
``kega-fusion``crashes with the following error on launch: 

```
exec /nix/store/namaw3lqwhx8bjbg8dvb9wnx2jarw26k-kega-fusion-3.63x/lib/kega-fusion/Fusion/nix/store/namaw3lqwhx8bjbg8dvb9wnx2jarw26k-kega-fusion-3.63x/lib/kega-fusion/Fusion: error while loading shared libraries: libGL.so.1: cannot open shared object file: No such file or directory
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install ``kega-fusion`` with ``nix-shell -p`` or any other way
2. Launch

### Notify maintainers

@abbradar 

### Metadata

```
console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.109, NixOS, 22.11 (Raccoon), 22.11.4037.cc45a3f8c98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - channels(aryl): `"nixpkgs"`
 - nixpkgs: `/home/aryl/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/231028
