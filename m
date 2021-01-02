From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python38Packages.dask: flaky?
Date: Sat, 02 Jan 2021 05:16:46 +0000
Message-ID: <108193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108193
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
There may be something flaky about the python3{789}Packages.dask build. It's been going on and off on hydra. I can't reliably reproduce the failures seen on hydra locally when building from the exact same commits that failed on hydra, but I have observed the same failure at least once on my machine.
![image](https://user-images.githubusercontent.com/641278/103451160-955e8a00-4c8e-11eb-83ec-7f0e5ef644e6.png)

https://hydra.nixos.org/job/nixpkgs/trunk/python38Packages.dask.x86_64-linux/all

**Expected behavior**
dask should build cleanly.


**Notify maintainers**
@FRidh

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.14, NixOS, 20.09.2290.647cc06986c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2290.647cc06986c"`
 - channels(mcgibbon): `"home-manager-20.09, nixos-21.03pre260232.733e537a8ad"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108193
