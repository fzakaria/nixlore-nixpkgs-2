From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sayonara: Scripts missing interpreter
Date: Wed, 14 Apr 2021 12:47:39 +0000
Message-ID: <119420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119420
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

The `sayonara-ctl` and `sayonara-query` python scripts in `bin` need their interpreter to be patched (and the `pydbus` module available).
```
[nix-shell:/dev/shm]$ sayonara-ctl 
/usr/bin/env: 'python3': No such file or directory
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p sayonara --run sayonara-ctl`

**Expected behavior**
A clear and concise description of what you expected to happen.

They should work :stuck_out_tongue:.

~~**Screenshots**~~
~~If applicable, add screenshots to help explain your problem.~~

~~**Additional context**~~
~~Add any other context about the problem here.~~

**Notify maintainers**

@deepfire

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-139-generic, Ubuntu, 18.04.5 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(bt1cn): `"nixpkgs-21.05pre281670.842f900e73c, nixgl, nixos-21.05pre270709.6b1057b452c"`
 - nixpkgs: `/home/bt1cn/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: sayonara
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119420
