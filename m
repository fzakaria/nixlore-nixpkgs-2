From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtualbox fails to build with 5.11 kernel
Date: Wed, 03 Mar 2021 02:36:45 +0000
Message-ID: <114949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114949
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Virtualbox fails to build with current unstable kernel 5.11, upstream already have some tickets opened for this at https://www.virtualbox.org/ticket/20198 .

**To Reproduce**
Steps to reproduce the behavior:
1. Use boot.kernelPackages = pkgs.linuxPackages_zen; # Or 5.11 equivalent
2. Set virtualisation.virtualbox.host.enable = true;
3. Try to nixos-rebuild

**Expected behavior**

Virtualbox build and works.

**Screenshots**

N/A

**Additional context**

N/A

**Notify maintainers**

@sander

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.15-zen2, NixOS, 21.05.20210224.f6b5bfd (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `"nixos-21.03pre268835.8c8731330b5, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: virtualbox
# a list of nixos modules affected by the problem
module: virtualbox
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114949
