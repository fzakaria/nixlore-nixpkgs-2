From: "pheki" <pheki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python37Packages.poetry fails with `error: pandas-1.4.4 not supported for interpreter python3.7`
Date: Sun, 04 Dec 2022 20:43:51 +0000
Message-ID: <204533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204533
X-GitHub-Login: pheki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `python37Packages.poetry`

### Build log
```shell
$ nix-shell -p python37Packages.poetry
error: pandas-1.4.4 not supported for interpreter python3.7
(use '--show-trace' to show detailed location information)
```

### Additional context
`poetry` still supports python 3.7, but the latest `pandas` requires python 3.8.

### Notify maintainers
@jbaum98 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.78-1-lts, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(myusername): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/myusername/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204533
