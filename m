From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-container: Unknown option: I
Date: Tue, 01 Sep 2020 17:14:11 +0000
Message-ID: <96916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96916
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I can create a VM with:

`nixos-rebuild build-vm -I nixpkgs=~/code/nixpkgs/ -I nixos-config='/home/davidak/root'`

i was not able to connect to the VM via network, so i tried to use container:

`sudo nixos-container create test --config-file ~/root -I nixpkgs=~/code/nixpkgs/`

but got this error

`Unknown option: I`

**To Reproduce**
Steps to reproduce the behavior:
1. see above

**Expected behavior**
vm and container should have consistent commands

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.19, NixOS, 20.03.2868.ff6a070b4ef (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"home-manager-20.03, nixos-20.03.2868.ff6a070b4ef, nixos-hardware, nixos-unstable-20.09pre239318.c59ea8b8a0e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96916
