From: "fxkrait" <fxkrait@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: super-productivity segfault
Date: Tue, 27 Oct 2020 23:56:34 +0000
Message-ID: <101883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101883
X-GitHub-Login: fxkrait
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
- super-productivity segfaults on launch

**To Reproduce**
Steps to reproduce the behavior:
1. Install super-productivity
2. run it

**Expected behavior**
- It should run

**Screenshots**
If applicable, add screenshots to help explain your problem.
![image](https://user-images.githubusercontent.com/7407672/97374029-8e716080-1874-11eb-83f6-eaae1478e2e7.png)

**Additional context**
- Don't know how to debug this, so making a bug report so those that know can look into into it.

**Notify maintainers**

@offlinehacker

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.16, NixOS, 20.09.1469.13d0c311e3a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09.1469.13d0c311e3a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101883
