From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: p7zip fails to cross-compile to mingw
Date: Mon, 10 Oct 2022 12:50:55 +0000
Message-ID: <195366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195366
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p pkgsCross.mingwW64.p7zip`

### Build log
[gist](https://gist.github.com/Thesola10/dd1039c2212b1dbdb6627a0adf330a80)

### Additional context
This can be useful to bundle cross-compiled executables into self-extracting archives, entirely within the Nix environment.

### Notify maintainers

@7c6f434c @06kellyjac

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.10-arch1-1, Arch Atomic, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(karim): `"git-goodies, nixgl, nixos-22.05, nixpkgs, sops"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/karim/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195366
