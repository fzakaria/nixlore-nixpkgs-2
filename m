From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't startup epiphany: can't bind mount
Date: Mon, 03 May 2021 16:35:40 +0000
Message-ID: <121603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121603
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Epiphany crashes on startup with a bind mount error.

**To Reproduce**
Steps to reproduce the behavior:
1. start epiphany

**Expected behavior**
The browser should startup

**Additional context**
Error:
```
bwrap: Can't bind mount /oldroot/nix/store/sbrass790gpdc1vsazal8fyjz057l904-mesa-21.0.1-drivers/lib on /newroot/run/opengl-driver/lib: No such file or directory
```
`/run/opengl-driver/lib` exists and opengl is enabled

I bet #107486 is relevant

**Notify maintainers**

@matthewbauer @talyz
**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.30, NixOS, 21.05.20210426.8e4fe32 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(pachums): `""`
 - nixpkgs: `/nix/store/i4c4ph7frbzhfrn4408ghpmayafdmhr3-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121603
