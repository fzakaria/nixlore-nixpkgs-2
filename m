From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: acme nixos test failure in apache httpd test cases
Date: Mon, 01 Mar 2021 13:24:07 +0000
Message-ID: <114751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114751
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The subtests for apache httpd in `nixosTests.acme` fail:

[i1dqvjb1zxy03kpv29b12bx4c4ay6yph-vm-test-run-acme.drv.log](https://github.com/NixOS/nixpkgs/files/6061849/i1dqvjb1zxy03kpv29b12bx4c4ay6yph-vm-test-run-acme.drv.log):

Removing these subtests makes the test pass:

https://github.com/NixOS/nixpkgs/blob/e72375464b32eac1d749e4905c17baf68320c73b/nixos/tests/acme.nix#L377-L392

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build -A nixosTests.acme`

**Expected behavior**

Test success.

**Screenshots**

**Additional context**

**Notify maintainers**

@NixOS/acme 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - nixosTests.acme
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114751
