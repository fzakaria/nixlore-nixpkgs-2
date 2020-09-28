From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kernel 5.9-rc6 fails to build on nixos-unstable-small
Date: Mon, 28 Sep 2020 21:06:34 +0000
Message-ID: <99035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99035
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Linux kernel 5.9-rc6 fails to build when making `drivers/gpu/built-in.a`.

**To Reproduce**
Steps to reproduce the behavior:
1. Use nixos-unstable-small channel at rev fc3766140c4b
2. Use `pkgs.linuxPackages_testing`
3. `nixos-rebuild switch --upgrade`

**Screenshots**
If applicable, add screenshots to help explain your problem.
![image](https://user-images.githubusercontent.com/3998/94485946-b2c21a80-01ac-11eb-9b66-fc75f28ef7e8.png)

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@NeQuissimus 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.0-rc5, NixOS, 21.03pre244416.daaa0e33505 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre244817.fc3766140c4, home-manager, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [pkgs.linuxPackages_testing]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99035
