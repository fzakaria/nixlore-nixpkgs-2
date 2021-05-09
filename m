From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.gremlinpython does not build
Date: Sun, 09 May 2021 14:05:57 +0000
Message-ID: <122350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122350
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
gremlinpython (a dependency of cassandra-driver, but otherwise no idea how important it is) fails to build.

**To Reproduce**
Steps to reproduce the behavior:
1. have a recent checkout of nixpkgs
2. nix-build -I nixpkgs=. -p python3Packages.gremlinpython
3. see how `setuptoolsBuildPhase` attempts to fetch something from the interwebs

**Notify maintainers**
@turion @ris

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.16, NixOS, 20.09.4058.22612485a46 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.4058.22612485a46, nixos-unstable-21.05pre287333.63586475587"`
 - channels(cmm): `"home-manager-20.09, nixpkgs-20.09.4058.22612485a46, nixpkgs-unstable-21.05pre287333.63586475587"`
 - nixpkgs: `/home/cmm/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - python3Packages.gremlinpython
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122350
