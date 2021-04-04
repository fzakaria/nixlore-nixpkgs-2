From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-modules/cartopy: globe tests fail
Date: Sun, 04 Apr 2021 08:05:17 +0000
Message-ID: <118449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118449
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

cartopy is currently marked broken because various tests are failing

**To Reproduce**

```
$ NIXPKGS_ALLOW_BROKEN=1 nix-shell -p python3Packages.cartopy
(...)
= 4 failed, 495 passed, 2 skipped, 113 deselected, 2 xfailed, 133 warnings in 7.21 seconds =
```

**Notify maintainers**

@mredaelli 

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.26, NixOS, 21.05.git.04a2b269d89 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(root): `"nixos-20.03pre194293.2436c27541b"`
 - nixpkgs: `/home/aengelen/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118449
