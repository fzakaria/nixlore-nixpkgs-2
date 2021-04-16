From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: osu-lazer doesn't build on latest unstable
Date: Fri, 16 Apr 2021 06:06:09 +0000
Message-ID: <119591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119591
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`osu-lazer` refuses to be built on latest unstable, throwing some errors I cannot understand due to not having experience with the build system.

**To Reproduce**
Steps to reproduce the behavior: `NIXPKGS_ALLOW_UNFREE=1 nix build --impure nixpkgs/nixos-unstable#osu-lazer`

**Expected behavior**
obvious

**Screenshots**
n/a

**Additional context**
I am currently in process of bisecting Nixpkgs to see where the error was introduced. I will amend this bug report once I find the commit to blame.

**Notify maintainers**
cc @oxalica

**Metadata**
Latest unstable at the moment of writing was `e019872af81e4013fd518fcacfba74b1de21a50e`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - osu-lazer
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119591
