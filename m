From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsMusl.haskellPackages.hslua-core: build fails
Date: Mon, 06 Feb 2023 11:42:40 +0000
Message-ID: <214916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214916
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
1. nix build .#pkgsMusl.haskellPackages.hslua-core

### Build log
```
Running 1 test suites...
Test suite test-hslua-core: RUNNING...
hslua-core
  Core module
    Error
      pcall
        raising an error in the error handler should give a 'double error': Test suite test-hslua-core: FAIL
```
Full logs:
  * https://termbin.com/yt5v
  * https://gist.github.com/superherointj/11db537fdb022ff09605846437dfa992

### Additional context
* It is Musl dynamic.
* Initial source of error was building `pkgsMusl.mysql` (likely through `pandoc`).

### Notify maintainers
?

### Metadata
```console
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.91, NixOS, 23.05 (Stoat), 23.05.20230204.0591d6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `""`
 - channels(intj): `""`
 - nixpkgs: `/nix/store/gm8c760jh9w22vybdj99g1ciz2npmj7c-source`
```

### References
* Upstream: https://github.com/hslua/hslua/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214916
