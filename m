From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Yadm build fails
Date: Sat, 10 Dec 2022 17:22:16 +0000
Message-ID: <205510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205510
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to build yadm fails with:
```
error: pyyaml-6.0 not supported for interpreter python2.7
```
Probably related to: https://github.com/NixOS/nixpkgs/pull/204023

### Steps To Reproduce
Steps to reproduce the behavior:
`nix build nixpkgs#yadm
`

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `0`
 - host os: `Linux 6.0.7-xanmod1, NixOS, 23.05 (Stoat), 23.05.20221130.e76c78d`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `""`
 - channels(quantmint): `""`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205510
