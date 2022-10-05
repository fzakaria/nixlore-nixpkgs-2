From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cplex: download url for source package is outdated, package not compatible with newer versions
Date: Wed, 05 Oct 2022 12:39:17 +0000
Message-ID: <194585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194585
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install pkgs.cplex.
2. Read error message.
3. Try to download https://developer.ibm.com/docloud/blog/2017/12/20/cplex-optimization-studio-12-8-now-available/
4. not reachable
5. Find different cplex version on IBM page, 22.1.0.
6. Try to build package with that cplex version

### Build log
```
building '/nix/store/918fqvjh5kx6bnq4wm5f2hd3m76q2wnr-cplex-128.drv'...
unpacking sources
patching sources
configuring
no configure script, doing nothing
building
JRE libraries are missing or not compatible....
Exiting....
glibPreInstallPhase
installing
dropIconThemeCache
glibPreFixupPhase
post-installation fixup
patchelf: getting info about '/nix/store/ax58hfnrw0wh11knmxbx4mgsfv3hdpxp-cplex-128/opl/bin/x86-64_linux/oplrun': No such file or directory
builder for '/nix/store/918fqvjh5kx6bnq4wm5f2hd3m76q2wnr-cplex-128.drv' failed with exit code 1
```
### Notify maintainers

Dear @bfortz I notice this package hasn’t been touched in a while, maybe you have moved on. But any hints how you would approach getting a working cplex, no matter the version, would be greatly appreciated.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
system: "x86_64-linux"
host os: Linux 5.10.126, NixOS, 21.11 (Porcupine)
multi-user?: yes
sandbox: yes
version: nix-env (Nix) 2.3.16
channels(root): "nixos-21.11.337967.573603b7fdb, unstable-22.05pre379159.dfd82985c27"
nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194585
