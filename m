From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python310Packages.shapely test fails with segmentation fault on aarch64-darwin
Date: Wed, 10 Aug 2022 21:22:52 +0000
Message-ID: <185996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185996
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. `nix-build -A python310Packages.shapely`

### Build log

https://gist.github.com/5dee86a455e3d36b4909aa3abb2e7642

### Additional context
Add any other context about the problem here.

### Notify maintainers

@knedlsepp 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

repro'd on commit id 08ca24c9f28a02c52ca0bc9ffe18c1b69bae2c59

```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.5.0, macOS 12.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixpkgs"`
 - channels(jade): `""`
 - nixpkgs: `/nix/store/laymyq0d4724hm86igwdbsv0vl1hxfgz-nixpkgs-src
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185996
