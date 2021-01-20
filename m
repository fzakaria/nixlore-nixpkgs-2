From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirt default network is broken
Date: Wed, 20 Jan 2021 11:25:00 +0000
Message-ID: <110142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110142
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Libvirt usually handles virtual network devices, interfaces, bridges and also the DHCP range. This seems to be broken.

**To Reproduce**
Steps to reproduce the behavior:
1. Start a VM connected to the default network
2. Don't get an IP


**Expected behavior**
DHCP is working

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Notify maintainers**
@fpletz 
@grahamc
@offlinehacker 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.6-zen1, NixOS, 21.03pre263901.68398d2dd50 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre263901.68398d2dd50"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
  libvirt
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110142
