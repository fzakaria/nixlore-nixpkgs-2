From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gtk-doc broken on staging
Date: Mon, 15 Jun 2020 09:02:43 +0000
Message-ID: <90458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90458
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
gtk-doc fails to build on staging

**To Reproduce**
Steps to reproduce the behavior:
1. `git checkout staging`
2. `nix-build -A gtk-doc`

**Expected behavior**
It should build, like on master.

**Screenshots**
```
pythonRecompileBytecodePhase
find: ‘/nix/store/mc57fx9abyhiskmxrmc1bb7sqlwx6y54-gtk-doc-1.32/lib/python3.8/site-packages’: No such file or directory
builder for '/nix/store/mylaa1gjjmwg3y2sfzyg4pn76qc6ar86-gtk-doc-1.32.drv' failed with exit code 1
error: build of '/nix/store/mylaa1gjjmwg3y2sfzyg4pn76qc6ar86-gtk-doc-1.32.drv' failed
```
**Notify maintainers**

@pSub @worldofpeace

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.17, NixOS, 20.09.git.dad4bcd22bd (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `""`
 - channels(lucas): `""`
 - nixpkgs: `/home/lucas/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: gtk-doc
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90458
