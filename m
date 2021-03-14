From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libstdcxx5 fails to build (master)
Date: Sun, 14 Mar 2021 00:03:49 +0000
Message-ID: <116261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116261
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
libstdcxx5 doesn't build on master. I think there were some issues with it not that long ago as well.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -i libstdcxx5`

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.18, NixOS, 21.05pre275822.916ee862e87 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(marek): `"nixos-21.03pre262347.257cbbcd3ab"`
 - channels(root): `"nixos-21.05pre275822.916ee862e87, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [ libstdcxx5 ]
# a list of nixos modules affected by the problem
module:
```

cc @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116261
