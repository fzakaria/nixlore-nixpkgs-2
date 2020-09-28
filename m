From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sshfs: failed to exec fusermount3: No such file or directory
Date: Mon, 28 Sep 2020 22:32:11 +0000
Message-ID: <99044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99044
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm on Ubuntu 20.04.1, and installed `sshfs`, but it fails:
```
> sshfs n64:/home/samuela sshfs_n64 
fuse: failed to exec fusermount3: No such file or directory
```

**To Reproduce**
Steps to reproduce the behavior:
1. Install sshfs via nix on an Ubuntu machine that does not have FUSE installed.
2. Try running sshfs

**Expected behavior**
Either to have FUSE installed as a dependency or an error message to be presented if that's not possible on non-NixOS systems.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@primeos 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-48-generic, Ubuntu, 20.04.1 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(skainswo): `"home-manager, nixpkgs-21.03pre244418.cc7d3ff1538"`
 - nixpkgs: `/home/skainswo/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99044
