From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Conan fails to build
Date: Wed, 01 Jul 2020 17:22:18 +0000
Message-ID: <91959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91959
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Conan fails to build due to the fact that six was updated in [this](https://github.com/NixOS/nixpkgs/pull/89723) pull request
```
ERROR: Could not find a version that satisfies the requirement six<=1.14.0,>=1.10.0 (from conan==1.25.0) (from versions: none)
ERROR: No matching distribution found for six<=1.14.0,>=1.10.0 (from conan==1.25.0)
builder for '/nix/store/warxlcb3hg228vbq0za2m7s3amy0i2cj-conan-1.25.0.drv' failed with exit code 1
error: build of '/nix/store/warxlcb3hg228vbq0za2m7s3amy0i2cj-conan-1.25.0.drv' failed
```
**To Reproduce**
`nix-env -iA nixos.conan`

**Expected behavior**
Conan should be updated to use the 1.15 version of six to build correctly.

**Notify maintainers**

@drewrisinger

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.47, NixOS, 20.09pre231796.22a81aa5fc1 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(narice): `"home-manager, nixos-20.09pre232722.b3251e04ee4"`
 - channels(root): `"nixos-20.09pre231796.22a81aa5fc1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: conan
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91959
