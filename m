From: "tom-tubeless" <tom-tubeless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: builder for '...-python3.10-httpie-3.2.1.drv' failed with exit code 1;
Date: Wed, 21 Dec 2022 08:39:32 +0000
Message-ID: <207075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207075
X-GitHub-Login: tom-tubeless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix flake update`
2. `sudo nixos-rebuild switch --flake .#hostname`

### Build log
```
building the system configuration...
error: builder for '/nix/store/zfpghqndc7bah1i713pifqvha6xqkldy-python3.10-httpie-3.2.1.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED tests/test_xml.py::test_valid_xml[file5] - KeyError: 0
       > FAILED tests/test_xml.py::test_xml_xhtml - KeyError: 0
       > FAILED tests/test_xml.py::test_invalid_xml[file0] - KeyError: 0
       > FAILED tests/test_xml.py::test_invalid_xml[file1] - KeyError: 0
       > FAILED tests/test_xml.py::test_invalid_xml[file2] - KeyError: 0
       > FAILED tests/test_xml.py::test_invalid_xml[file3] - KeyError: 0
       > FAILED tests/test_xml.py::test_invalid_xml[file4] - KeyError: 0
       > FAILED tests/test_xml.py::test_invalid_xml[file5] - KeyError: 0
       > FAILED tests/test_xml.py::test_invalid_xml[file6] - KeyError: 0
       > = 282 failed, 712 passed, 25 skipped, 3 deselected, 3 xfailed, 1 xpassed, 333 warnings in 96.73s (0:01:36) =
       For full logs, run 'nix log /nix/store/zfpghqndc7bah1i713pifqvha6xqkldy-python3.10-httpie-3.2.1.drv'.
error: 1 dependencies of derivation '/nix/store/jvcnzgqllpkkq8iihqri0g0a1h7spypg-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z8bvma4n954icxj5fk08mgavx12shqrk-httpie-3.2.1-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k747q1g86krfyvaq3qfx23q7zg7xhxnf-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/szn68cq7ldahp1p4fxld37x4mz1v7dab-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2mr6y0538cyqhydl5chckwjq7k3fd3qd-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/krwjpif7w3bj6rlsbczv6xw0mx6lrnp4-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gdvhs8zyhkgmhxzfw2jng0nk41vb9nk0-nixos-system-flores-23.05.20221218.04f574a.drv' failed to build
```
### Additional context
[I created a gist for the full logs](https://gist.github.com/tom-tubeless/337037fc92893c7991e7399b77299e53).

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ ->> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.11-zen1, NixOS, 23.05 (Stoat), 23.05.20221209.2dea0f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `""`
 - nixpkgs: `/nix/store/lx6kxzgv71v4rwj93vys80j4cbmv1ah2-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207075
