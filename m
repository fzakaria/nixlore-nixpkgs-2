From: "placek" <placek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rtw89-firmware-unstable 2022-12-18 fail to build
Date: Tue, 20 Dec 2022 10:36:59 +0000
Message-ID: <206988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206988
X-GitHub-Login: placek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Build log
```
error: builder for '/nix/store/mg1xjg8v5lnm076c5nr1yy2wglmq32ri-rtw89-firmware-unstable-2022-12-18.drv' failed with exit code 1;
       last 9 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/0wkx1wcb3nmg20fkbd8kdsy1kqr6cw49-source
       > source root is source
       > patching sources
       > configuring
       > no configure script, doing nothing
       > installing
       > cp: missing destination file operand after '/nix/store/24g6mmjnlgw2yvg9fvsvfgahxnyg9nl5-rtw89-firmware-unstable-2022-12-18/lib/firmware/rtw89'
       > Try 'cp --help' for more information.
       For full logs, run 'nix log /nix/store/mg1xjg8v5lnm076c5nr1yy2wglmq32ri-rtw89-firmware-unstable-2022-12-18.drv'.
error: 1 dependencies of derivation '/nix/store/kyvjzkq3dw82h8bbf3vqkf45z2hikh86-rtw89-firmware-unstable-2022-12-18-xz.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qx45vny3mkjrkp9k8k34a7x63vmggb11-firmware.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1pdnri7qgcghaynd1wx8hx1qvsy1v4a2-nixos-system-omega-23.05.20221220.762426b.drv' failed to build
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206988
