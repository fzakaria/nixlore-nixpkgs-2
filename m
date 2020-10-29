From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tests/prometheus fails since thanos 0.14.0 -> 0.15.0 upgrade
Date: Thu, 29 Oct 2020 23:12:02 +0000
Message-ID: <102112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102112
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Commit fc2a1452facc7cfea585096e411f643d7699f717 breaks the prometheus test.

**To Reproduce**
Steps to reproduce the behavior:
```
git checkout master
nix-build nixos/tests/prometheus.nix
git revert fc2a1452facc7cfea585096e411f643d7699f717
nix-build nixos/tests/prometheus.nix
```

**Additional context**
https://github.com/NixOS/nixpkgs/pull/98901

**Notify maintainers**
@basvandijk 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: thanos, nixosTests.prometheus
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102112
