From: "xkix" <xkix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: 1 dependencies of derivation '/nix/store/6ca96cgyld0zpa3knanmwab2z444c5i1-git-annex-10.20220724.drv' failed to build
Date: Thu, 01 Sep 2022 15:42:30 +0000
Message-ID: <189296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189296
X-GitHub-Login: xkix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-env -iA nixpkgs.git-annex`

### Build log
```
This failure can be reproduced by running:
> recheck (Size 3) (Seed 8846378510726182700 3703892287562748139) Identical output as Blaze

Use '--hedgehog-replay "Size 3 Seed 8846378510726182700 3703892287562748139"' to reproduce.

Use -p '/Identical output as Blaze/' to rerun this test only.
  Unit tests
Encoding an empty builder returns an empty builder: OK

1 out of 3 tests failed (0.56s)
Test suite tests: FAIL
Test suite logged to: dist/test/bsb-http-chunked-0.0.0.4-tests.log
1 of 2 test suites (1 of 2 test cases) passed.
error: builder for '/nix/store/5h78lmj0qaq25hrq3nahwcidkgfcw3sh-bsb-http-chunked-0.0.0.4.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/vbqq8dr9izdrcasc984sja6d4r00lk5a-warp-3.3.21.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6ca96cgyld0zpa3knanmwab2z444c5i1-git-annex-10.20220724.drv' failed to build
```
### Notify maintainers
Peter Simons <simons@cryp.to>
Roosembert (Roosemberth) Palacios <roosembert.palacios+nixpkgs@posteo.ch>

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"i686-linux"`
 - host os: `Linux 4.4.0-210-generic, Ubuntu, 16.04.7 LTS (Xenial Xerus), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.10.3`
 - channels(some1): `"nixpkgs"`
 - nixpkgs: `/home/some1/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189296
